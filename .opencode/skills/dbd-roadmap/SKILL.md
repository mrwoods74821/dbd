---
name: dbd-roadmap
description: What's implemented, what's broken, and what to work on next in the DBD gamemode — priorities, missing features, and known bugs. Use when the user asks what to do, what's next, what's missing, or for planning work. Also use when working on hooks, pickup/carry, hatch, exit gates, pallet spawning, or AI generator pathfinding. Front-loads: TODO, roadmap, what next, missing, broken, sacrifice hook, pickup carry, hatch, exit gate, pallet spawn, AI generator.
---

# DBD Gamemode — Roadmap & Known Gaps

The authoritative source is `TODO.md` at the repo root. This skill summarizes it
and adds implementation pointers verified against the code. **Read TODO.md for
the latest status** — it may have been updated since this skill was written.

## What works (as of Jul 2026)

- Killer AI: 5 killers (Trapper/Hillbilly/Wraith/Nurse/Huntress) with melee/lunge,
  Mori, doors, lockers, bloodlust, stun, stuck-detection.
- Survivor health states: healthy → injured → dying → dead, with bleed-out,
  recovery, healing (self + teammate), Mori vulnerability.
- Generators: spawn pool (hardcoded per-map + BSP parse + editor), repair
  monitoring (player holds key, AI repairs passively if still), progress sync,
  completion gating.
- Round state machine, possession (player plays survivor; killer is AI),
  spectator fallback, win checks, cleanup.
- In-game generator spawn-point editor (admin), JSON persistence.
- Terror-radius music, red-stain filter, killer FPV body model, HUD.
- Pallet entity (drop/pull/destroy/vault mechanics exist).
- Trapper bear trap, Huntress hatchet.

## Tier 1 — Core loop is broken without these (HIGHEST PRIORITY)

### 1. Sacrifice Hooks (THE killer objective) — NOT IMPLEMENTED
Killers can only Mori (gated, requires downed survivor past threshold) or let
survivors bleed out (~4 min, `status.lua:83` `DyingTimeDefault`). In real DBD,
hooking survivors is how killers win. **This is the #1 gap.**

Scaffolding already present:
- `SoundsHooked` slot in survivor sounds tables (placeholder `common/NULL.wav`)
- `DBD.SurvivorHooked` anim event referenced in `init.lua:44`

Needs:
- [ ] `dbd_hook` entity with states: `None → Sacrifice → Struggle → Sacrificed`
- [ ] Hook spawn logic (per-map hardcoded like `DBD_MAP_GEN_POSITIONS`, + editor)
- [ ] Integrate into `DBD_CheckWin` (`sv_round.lua:196`) — sacrificed = dead
- [ ] Hook counts as a win condition for the killer

### 2. Pickup & Carry — NOT IMPLEMENTED
No code in `npc_drg_dbdkiller_base.lua`. Killer must pick up a downed survivor,
carry to hook, hang them. Downed state exists (`DoDyingState`).

Needs:
- [ ] `ENT:PickupSurvivor(surv)` / carry state on killer base (slowdown while
      carrying, drop-on-stun)
- [ ] Wiggle/struggle meter on carried survivor (other survivors can bodyblock
      to force drop)
- [ ] `ENT:HookSurvivor(hook)` interaction (in range of `dbd_hook`, play anim)

## Tier 2 — Existing systems don't connect to the round

### 3. AI survivors never pathfind to generators
`AI_FindObjectives()` (`drgbase_nextbot_dbdsurvivor/ai.lua:726`) **ONLY searches
for injured survivors to heal**. `DBD_MonitorGenerators` (`sv_generators.lua:392`)
gives passive repair IF an AI survivor happens to stand still near a gen, but
they never choose to go to one. With the killer as AI and survivors as AI, gens
will essentially never complete unless a player survivor repairs.

Needs:
- [ ] Extend `AI_FindObjectives` to find incomplete `sent_dbd_generator`
- [ ] Add patrol/repair objective so AI walks to and stands at a gen

### 4. Pallets aren't spawned and can't be used by AI
Two problems in `dbd_pallet/init.lua`:
- `Drop()` only triggered by `PlayerUse` hook (`init.lua:15`) — only possessed
  survivors can drop pallets. Unpossessed AI calls `AI_Vault()` (`ai.lua:594`)
  which vaults obstacles but never drops a pallet.
- No `DBD_SpawnPallets()` equivalent to `DBD_SpawnGenerators()`. Pallets never
  spawn at round start.

Needs:
- [ ] Pallet spawn logic (per-map hardcoded positions + editor, mirror gens)
- [ ] AI pallet-drop decision (drop when killer close behind)

### 5. Hatch — referenced but not implemented
Model exists: `content/models/dbd/interactable_objects/hatch/hatch_ref.mdl`.
Referenced in survivor's `DBDObjects` table (`shared.lua:55`) and music system.
No `dbd_hatch` entity, no spawn logic, no escape code.

Needs:
- [ ] `dbd_hatch` entity
- [ ] Spawn when only 1 survivor remains
- [ ] Open with key OR stands open; allow instant escape

## Tier 3 — Needed for faithful DBD feel

### 6. Exit gate switches are fake
`DBD_SpawnEscapeZones` (`sv_generators.lua:428`) picks two far-apart spawn points
as escape coordinates — walking within 120 units auto-escapes
(`DBD_MonitorEscape:460`). Real DBD has physical lever switches with a ~3s channel
time after gens are powered.

Needs:
- [ ] Replace coordinate-zones with real lever switch entities
- [ ] Channel time on switch, gates open for a time window

### 7. Killers can't break pallets/walls (player-driven)
`dbd_pallet:Destroy()` exists (`init.lua:320`) but only reachable via damage.
Possessed killer has no "break pallet" interaction wired up.

Needs:
- [ ] Add break-pallet bind/interaction to possessed killer base

## Tier 4 — Polish (not required for "basic")

- [ ] Totems (hex/boon/cleansing)
- [ ] Basement (basement hook set, basement entity)
- [ ] Chest searches / items
- [ ] Perks
- [ ] Killer's "break generator" regression kick

## Recommended order of work

1. **Hooks + pickup/carry (Tier 1)** — without this, killers have no win condition
2. **AI generator pathfinding (Tier 2)** — without this, survivors can't win solo
3. **Pallet spawning + AI pallet use (Tier 2)** — without this, chases have no structure
4. **Hatch (Tier 3)** — small, model already exists
5. **Exit gate switches (Tier 3)** — replace coordinate-zones with real levers

Tiers 1+2 alone would make the basic DBD loop functional for both solo and multiplayer.

## Known bugs / gotchas (not in TODO.md)

- **`dbd_volunteer_killer` is misnamed**: after the recent role flip, the
  volunteer now plays a *survivor* (killer is AI). The concommand name and its
  broadcast message ("volunteered as killer next round") are stale. If asked to
  "fix the volunteer command", this is the context.
- **`dbd.txt` says `"base" "base"`** but `shared.lua` calls `DeriveGamemode("sandbox")`
  — the manifest is stale; effective base is sandbox.
- **Two different authors**: `dbd.txt` → elijah, `shared.lua` → dayflare.
- **Hot-path `ents.FindByClass("npc_drg_dbd_s*")`** runs every Think in
  `MoriChecks` on every killer — fine for 1 killer but scales poorly.
- **`AI_HandleAvoidEnemy` is duplicated** in ai.lua (both `OnAvoidAfraidOf` and
  `AI_HandleAvoidEnemy` contain near-identical ~130-line dead-end logic). The
  latter is currently unused (`OnAvoidAfraidOf` is the live one).

## When the user asks "what should I work on?"

Recommend the Tier 1 items first (sacrifice hooks + pickup/carry) — they're the
blocking gap for a real killer win condition. Offer the recommended order above.
For a quick win, the Hatch (Tier 3) is small and the model already exists.
