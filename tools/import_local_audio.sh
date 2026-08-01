#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    printf 'Usage: %s /path/to/local/source/files\n' "$0" >&2
    exit 64
fi

src_dir=$(realpath "$1")
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
gamemode_dir=$(realpath "$script_dir/..")
out_dir="$gamemode_dir/content/sound/dbd"
manifest="$out_dir/AUDIO_IMPORT_MANIFEST.json"

command -v ffmpeg >/dev/null 2>&1 || { echo 'ffmpeg is required' >&2; exit 69; }
command -v python3 >/dev/null 2>&1 || { echo 'python3 is required' >&2; exit 69; }
[[ -f "$manifest" ]] || { echo "missing manifest: $manifest" >&2; exit 66; }
mkdir -p "$out_dir"

python3 - "$manifest" "$src_dir" "$out_dir" <<'PY'
import glob
import json
import pathlib
import subprocess
import sys

manifest_path = pathlib.Path(sys.argv[1])
src_dir = pathlib.Path(sys.argv[2])
out_dir = pathlib.Path(sys.argv[3])
data = json.loads(manifest_path.read_text())
rate = str(data["sample_rate_hz"])
channels = str(data["channels"])
missing = []

for source in data["sources"]:
    video_id = source["video_id"]
    matches = sorted(p for p in src_dir.glob(video_id + ".*") if p.is_file())
    if not matches:
        missing.append(video_id)
        continue
    input_path = matches[0]
    for segment in source["segments"]:
        output_path = out_dir / (segment["name"] + ".wav")
        cmd = ["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", "-ss", segment["start"], "-i", str(input_path)]
        if segment["end"] is not None:
            def seconds(value):
                parts = [float(part) for part in str(value).split(":")]
                total = 0.0
                for part in parts:
                    total = total * 60 + part
                return total

            duration = seconds(segment["end"]) - seconds(segment["start"])
            if duration <= 0:
                raise RuntimeError(f"invalid segment duration: {segment}")
            cmd += ["-t", f"{duration:.3f}"]
        cmd += ["-vn", "-acodec", "pcm_s16le", "-ar", rate, "-ac", channels, str(output_path)]
        subprocess.run(cmd, check=True)
        print(output_path)

if missing:
    print("Missing local source IDs: " + ", ".join(missing), file=sys.stderr)
    raise SystemExit(2)
PY
