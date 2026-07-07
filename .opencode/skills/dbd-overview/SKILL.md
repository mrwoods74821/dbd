---
name: dbd-overview
description: Architecture and conventions of the "dbd" Garry's Mod gamemode (Dead by Daylight port). Use when editing ANY file under gamemodes/dbd/ — gamemode/, entities/, content/, or ext/. Front-loads: dbd, DBD_, gamemodes/dbd, DrGBase nextbot, killer, survivor, generator, pallet, DBD_NPCS, DBD_RANGE_METER, ROUND_ACTIVE, sv_round, sv_players, sv_generators, npc_drg_dbd.
---

# DBD Gamemode — Architecture & Conventions

A faithful **Dead by Daylight** port for Garry's Mod. Derives from `sandbox`,
built on the **DrGBase** NextBot framework (vendored in `ext/`). Solo-capable:
1 player plays a survivor (killer runs as AI), or players can possess any role.

## Top-level layout

```
gamemodes/dbd/
  dbd.txt              # gamemode info file (base = "base", but shared.lua DeriveGamemode("sandbox"))
  TODO.md              # completion roadmap — READ THIS for what to work on next
  gamemode/            # the GM table + round/spawn/gen/player server logic + HUD/music client logic
  entities/entities/   # killers, survivors, generators, pallets, hatches, traps, FPV prop
  content/             # materials, models, particles, sound, maps (mounted relative to garrysmod/)
  ext/                 # vendored addon deps (DrGBase, NikNaks BSP, etc.) — 9 numbered folders
```

## gamemode/ file map (load order matters)

`init.lua` is the SERVER entry. It `AddCSLuaFile`s all client/shared files, then
`include`s server modules in order:

| File | Realm | Purpose |
|------|-------|---------|
| `shared.lua` | both | `GM.Name/Author/Version`, `DeriveGamemode("sandbox")`, teams, `GM.DBD_Killers`/`DBD_Survivors` lists, round/win enums, `DBD_GEN_MAX` |
| `sh_dbd_niknaks.lua` | both | sets `DBD.HasNikNaks` / `DBD.BSP` (BSP parsing for PVS/spawn checks) |
| `sh_dbd_survivor_setup.lua` | both | all `DBD_SVR_CVAR_*` ConVars (survivor stats), defines `DBD_RANGE_METER` |
| `sh_dbd_lockers.lua` | both | Vehicle meta methods (`SearchEmpty`/`SearchFound`) for locker entity |
| `sv_round.lua` | server | Round FSM, `DBD_StartRound`/`EndRound`/`Cleanup`/`CheckWin`, `DBD_Think` |
| `sv_players.lua` | server | Spawn-point gathering, `DBD_PickSpawn`, possession assignment, spectator, input filter |
| `sv_generators.lua` | server | Gen spawning, repair monitoring, escape zones, gen validation/spread |
| `sv_bsp_static.lua` | server | BSP sprp-lump parser, hardcoded gen positions per map (`DBD_MAP_GEN_POSITIONS`) |
| `sv_editor.lua` | server | In-game generator spawn-point editor (admin), JSON persistence in `data/dbd/` |
| `sv_dbd_trapper_movement.lua` | server | Trapper-specific movement hooks |
| `cl_init.lua` | client | entry, includes the cl_* files |
| `cl_hud.lua`, `cl_dbd_survivor_hud.lua`, `cl_dbd_survivor_menu.lua` | client | HUD + menus |
| `cl_dbd_music.lua` | client | terror-radius music |
| `cl_dbd_killer_settings.lua` + `cl_dbd_killer_convars_{abc,defg,higkl,mnop,qz}.lua` | client | killer client ConVars (split alphabetically, ~17k lines total) |
| `cl_dbd_nb_helpers.lua`, `cl_dbd_killicons.lua`, `cl_editor.lua`, `cl_net.lua` | client | net receivers, killicons, editor UI |

**Loading order rule:** `shared.lua` must load before entity scripts because it
defines `DBD_RANGE_METER`, which survivor entity files reference at file-load time.

## entities/entities/ map

| Path | Type | Notes |
|------|------|-------|
| `npc_drg_dbdkiller_base.lua` | base | Shared killer base (1,084 lines): melee/lunge, Mori, doors, lockers, bloodlust, stun, stuck-detection. `ENT.Base = "drgbase_nextbot"`. Ends with `AddCSLuaFile()` + `DrGBase.AddNextbot(ENT)`. |
| `npc_drg_dbd{trapper,hillbilly,wraith,nurse,huntress}.lua` | killer | `ENT.Base = "npc_drg_dbdkiller_base"`. Active killers in `GM.DBD_Killers`. |
| `npc_drg_dbd{doctor}.lua` | killer | Exists but currently dropped from the active roster. |
| `drgbase_nextbot_dbdsurvivor/{init,ai,actions,status,sounds,shared}.lua` | folder ENT | Survivor base — multi-file NextBot. `ENT.Base = "drgbase_nextbot"`. |
| `npc_drg_dbd_s{01..05}_*.lua` | survivor | `ENT.Base = "drgbase_nextbot_dbdsurvivor"` (Dwight/Meg/Claudette/Jake/Nea). Listed in `GM.DBD_Survivors`. |
| `sent_dbd_generator/{init,shared,cl_init}.lua` | SENT | The generator entity. `ENT.Base = "base_anim"`. Uses `SetupDataTables` NetworkVars for progress/sides. |
| `dbd_pallet/` | SENT | Pallet (drop/pull/destroy/vault). Only droppable via `PlayerUse` hook currently. |
| `dbd_trappertrap/` | SENT | Trapper's bear trap. |
| `dbd_spawnlockers/` | SENT | Locker spawner. |
| `obj_dbd_hatchet/` | SENT | Huntress hatchet projectile. |
| `prop_dbdfpv.lua` | SENT | First-person view body model for killers. |
| `npc_drg_dbdillusion{move,stat}.lua` | killer | Illusion entities (Hillbilly/Wraith). |

## Key globals (defined across gamemode/)

```
DBD_NPCS        = { killer = ENT, survivors = {ENT,...} }   -- active round NPCs
DBD_PLAYER_NPCS = { [ply] = npc }   -- which NPC each player possesses
DBD_NPC_PLAYER  = { [npc] = ply }   -- reverse map
DBD_NPC_ROLE    = { [npc] = "killer"|"survivor" }
DBD_ESCAPED     = { [ply] = true }  DBD_ESCAPED_COUNT = int
DBD_STATE       = ROUND_WAITING|ROUND_PREP|ROUND_ACTIVE|ROUND_ENDED
DBD_WINNER      = WIN_NONE|WIN_SURVIVOR|WIN_KILLER|WIN_DRAW
DBD_STATE_DEADLINE = CurTime() + X
DBD_CONVARS     = { round_time, prep_time, end_time, generators_required, generators_max, repair_rate, ai_repair_rate, repair_range }
DBD_GENERATORS  = { ENT,... }       DBD_ESCAPE_ZONES = { Vector,... }
DBD_EDITOR_POINTS / DBD_EDITOR_OPEN  -- gen spawn editor state
DBD_GEN_POSITIONS / DBD_MAP_GEN_POSITIONS  -- per-map gen spawn cache
DBD_VOLUNTEER_KILLER  -- ply who ran dbd_volunteer_killer (now plays survivor)
```

## Critical constants

- `DBD_RANGE_METER` (in `sh_dbd_survivor_setup.lua`) — 1 DBD meter in Source
  units. Used EVERYWHERE for ranges. Multiply by it for meter-based distances.
- Teams: `TEAM_SURVIVOR=1`, `TEAM_KILLER=2`, `TEAM_SPECTATOR=3`.
- Round/win enums are plain ints (`ROUND_*`, `WIN_*`), defined in `shared.lua`.

## Conventions

- **Prefix everything** with `DBD_` for globals/functions/ConVars/net strings.
  Entity classes use `npc_drg_dbd*` (killers), `npc_drg_dbd_s*` (survivors),
  `sent_dbd_*`/`dbd_*` (interactables).
- **ConVars**: server gameplay ConVars go in `DBD_CONVARS` table (defined in
  `init.lua`/`sv_generators.lua`). Survivor-tuning ConVars use the
  `DBD_SVR_CVAR_*` globals (defined in `sh_dbd_survivor_setup.lua`). Killer
  client ConVars live in the alphabetically-split `cl_dbd_killer_convars_*.lua`.
- **Net strings**: declared with `util.AddNetworkString` in `init.lua`.
  Convention: `"DBD_<Name>"`.
- **Per-entity state**: prefer `SetupDataTables`/`NetworkVar` for replicated
  state (see `sent_dbd_generator/shared.lua`). `SetNWBool("DBD_IsNextbot",true)`
  / `"DBD_IsSurvivor"` flag DBD nextbots for filtering.
- **DrGBase possession**: players don't spawn as their own entity — they
  `Possess` a NextBot. `DBD_LockPossession` (sv_players.lua) locks dispossess
  during active rounds and overrides `PossessionControls` for 8-dir movement.
- **Custom_ override pattern**: the killer/survivor bases define empty
  `ENT:Custom_<Event>()` hooks (e.g. `CustomInitialize_Personal`,
  `Custom_StartMeleeAttack`, `Custom_KickOpenDoor`, `Custom_LockerOpen`,
  `Custom_Stun`, `Custom_PlaySequence`). Subclasses override these instead of
  the base method. See the dbd-nextbot-patterns skill.
- **Spawn-point system**: `DBD_GetSpawnPoints()` caches all map spawn entities
  across many classes + NikNaks BSP fallback + navmesh fallback. Used by both
  player/NPC spawning and gen-position validation.
- **Per-map data**: hardcoded gen positions in `DBD_MAP_GEN_POSITIONS`
  (`sv_bsp_static.lua`), keyed by lowercased map name. Editor points persist as
  JSON in `data/dbd/<map>_editorpoints.json`.
- **Code style is loose**: tabs, sparse spacing, magic numbers common (ranges
  like `75`, `315`, `111` scattered in killer base). Match surrounding style
  when editing; don't reformat untouched code.
- **Commit style**: short imperative subject, no conventional-commit prefix.
  See `git log --oneline`.

## Two authors recorded (historical)

`dbd.txt` says `elijah`; `shared.lua` says `dayflare`. The repo is
`github.com/dayflaree/dbd`. Treat the active author/maintainer as elijah.

## When something seems missing

Check `TODO.md` first — it tracks what's implemented vs broken vs stubbed.
Then see the dbd-roadmap skill.
