---
name: dbd-round-systems
description: How the DBD round loop, player/NPC spawning, possession, generators, escape, and win conditions work end-to-end. Use when editing round flow, spawn logic, possession, generators, escape zones, or win checks. Front-loads: DBD_Think, DBD_StartRound, DBD_EndRound, DBD_CheckWin, DBD_PickSpawn, DBD_AssignPlayerToNPC, DBD_SpawnGenerators, DBD_MonitorGenerators, DBD_MonitorEscape, DBD_SpawnEscapeZones, ROUND_ACTIVE, survivorPly, volunteer.
---

# DBD Round, Spawn, Possession & Win Systems

## Round state machine (`sv_round.lua`)

```
ROUND_WAITING (0)  -- needs >=1 player AND gen positions for current map
   │  DBD_Think() polls; skips if editor open
   ▼
ROUND_PREP (1)     -- cvPrepTime countdown (default 8s), broadcasts "Round starting..."
   │
   ▼
ROUND_ACTIVE (2)   -- DBD_STATE_DEADLINE = CurTime()+cvRoundTime (default 1200s)
   │  Each Think: DBD_MonitorPlayers, DBD_MonitorGenerators, DBD_MonitorEscape
   │  Ends when DBD_CheckWin() true OR deadline expires (killer wins on timeout)
   ▼
ROUND_ENDED (3)    -- cvEndTime (default 12s) then DBD_Cleanup -> back to WAITING
```

`DBD_Think()` is called from `GM:Think()` in `init.lua`. State transitions go
through `DBD_SetState(s, winner)` which broadcasts `DBD_RoundState` net msg.

## Round start flow (`DBD_StartRound`)

1. Gather active players. The **volunteer** (`dbd_volunteer_killer` concommand,
   stored in `DBD_VOLUNTEER_KILLER`) is assigned to the **killer NPC**. If no
   volunteer is valid, `players[1]` is assigned to the killer instead.
2. Reset all `DBD_NPCS`/`DBD_PLAYER_NPCS`/etc. tables.
3. Pick killer spawn: `DBD_PickSpawn(spawns)` from all spawn points.
4. Spawn killer NPC (`table.Random(GM.DBD_Killers)`), `DBD_LockPossession`,
   set `DBD_NPC_ROLE[killer] = "killer"`.
5. Compute survivor spawns: `DBD_GetOppositeSpawns` filters spawns to the side
   of the map away from the killer (dot-product against centroid, relaxing
   threshold if <4 candidates).
6. Spawn 4 survivor NPCs (`GM.DBD_Survivors`, cycled), each via `DBD_PickSpawn`
   with `{ minKiller=1500, minSurvivor=400, avoidKillerPVS=true }`.
7. `DBD_SetupRelationships`: killer hates survivors (D_HT), survivors fear
   killer (D_FR), survivors like each other (D_LI).
8. Assign survivor players to NPCs front-to-back via `DBD_AssignPlayerToNPC`.
   Unassigned players → spectator.
9. `DBD_SpawnGenerators()` + `DBD_SpawnEscapeZones()`.
10. `DBD_VOLUNTEER_KILLER = nil` (consumed).

## Spawn picking (`DBD_PickSpawn`, sv_players.lua)

- 40 attempts: random spawn point + ±128 jitter, trace-hull to ground, then
  check `minKiller`/`maxKiller` radius, `avoidKillerPVS` (BSP PVS test), and
  `minSurvivor` (distance to already-placed survivors).
- **Best-effort fallback**: tracks `bestPos` (max min-distance to existing
  entities) across attempts; returns it if no candidate fully satisfies
  constraints. This prevents stacking when spawns are clustered.
- Final fallback: `spawns[math.random(#spawns)]`.

`DBD_GetSpawnPoints()` caches spawn points from: `info_player_*` entities →
NikNaks BSP data → navmesh areas (>80x80) → `Vector(0,0,100)`.

## Possession system

Players never spawn as their own pawn. They `Possess` a DrGBase NextBot:

- `DBD_AssignPlayerToNPC(ply, npc)` (sv_players.lua): unspectates, stashes player
  at spawn, then `timer.Simple(0.2, ...)` calls `npc:Possess(ply)`. On success
  updates `DBD_PLAYER_NPCS`/`DBD_NPC_PLAYER` and sends `DBD_Role` net msg.
- `DBD_LockPossession(npc)`: overrides `CanDispossess` (only during non-active
  rounds) and `PossessionControls` (forces `PossessionFaceForward` +
  `Approach`-based 8-dir movement).
- `DBD_MonitorPlayers()` (called each active Think): detects dead/escaped NPCs
  or lost possession, moves the player to spectator.
- View forcing in `GM:Think` (init.lua): possessed **killers** locked to
  first-person preset (`DrGBasePossessionView = 2`); survivors stay third-person.

Relationships are set on the NPC, not the player. Players are hidden
(`SetNoDraw`, `SetNotSolid`, `COLLISION_GROUP_IN_VEHICLE`) while possessing.

## Win conditions (`DBD_CheckWin`, sv_round.lua)

```
killer dead/invalid                  -> WIN_SURVIVOR
alive survivors == 0, escaped == 0   -> WIN_KILLER
alive survivors == 0, escaped > 0    -> WIN_SURVIVOR
round deadline expired               -> WIN_KILLER  (in DBD_Think, not CheckWin)
```

`aliveSurvivors` counts NPCs with `Health() > 0 and not DBD_Escaped`.

## Generators (`sv_generators.lua` + `sent_dbd_generator/`)

**Spawn pool** (`DBD_GetGenPool`): merges hardcoded positions
(`DBD_MAP_GEN_POSITIONS[map]`, in sv_bsp_static.lua) + editor points
(`DBD_EDITOR_POINTS`, JSON in `data/dbd/`). Random subset up to
`cvGenMax` (default 7) is spawned each round.

**Entity** (`sent_dbd_generator`): `base_anim`, NetworkVars for `Progress`
(0-100), `Repairing`, `Visible`, `HasCollision`, and 4 side-bools
(`SideFront/Back/Left/Right`). `GetSideForPos(pos)` determines which side a
survivor is on; `IsSideInteractable(side)` checks the bool. Detects
indoor/outdoor via sky trace (skin/bodygroup).

**Repair monitoring** (`DBD_MonitorGenerators`, each active Think):
- For each incomplete gen, for each alive survivor in range (`cvRepairRange`,
  default 90): possessed survivors must hold `cvRepairKey` (default IN_RELOAD);
  AI survivors repair passively if standing still (`vel < 20`) at `cvAiRepairRate`.
- Progress += `rate * FrameTime()`. At 100 → `markComplete` → `syncGenState`
  broadcasts `DBD_GenProgress`.
- Repair anim: finds a sequence containing "repair" (not "fail"/"skill") in the
  survivor's model and swaps `IdleAnimation` while repairing.

**Win gate**: `DBD_AllGensComplete()` when completed >= `cvGenRequired`
(default 5). Broadcasts "All generators complete! Exit gates powered".

## Escape (`DBD_SpawnEscapeZones` + `DBD_MonitorEscape`)

**Currently fake** (see roadmap): picks the two spawn points farthest apart as
escape coordinates. `DBD_MonitorEscape` (each active Think, only after all gens
done): any survivor within 120 units of a zone → `DBD_Escaped=true`,
increments `DBD_ESCAPED_COUNT`, dispossesses, hides NPC, spectates player.

Real DBD uses lever switches with a channel time — replacing this is a roadmap item.

## Hatch (`sv_hatch.lua` + `entities/dbd_hatch/`)

`DBD_SpawnHatch()` spawns the hatch entity. Spawn position priority:
1. Hardcoded map positions (`DBD_MAP_HATCH_POSITIONS[map]` in `sv_hatch.lua`).
2. Automatic outdoor finder (`DBD_FindHatchSpawn`) using navmesh / player spawns
   and sky/flatness/clearance validation.

`DBD_MonitorHatch()` opens the hatch when one survivor remains, watches for
survivors entering the escape radius, and lets possessed killers close it.
`DBD_HatchEscapeSequence()` animates the survivor dropping through the hatch.

## Input filter (`sv_players.lua` StartCommand hook)

- Possessed killers can't jump (`IN_JUMP` removed) — keeps them grounded.
- `KEY_V` always removed (view cycling overridden in Think).
- WASD spam filtered (`DBD_SPAM_COOLDOWN = 0.3`) to prevent input floods.

## Editor (`sv_editor.lua` + `cl_editor.lua`)

Admin-only concommands `dbd_editor` / `dbd_gen_editor` toggle an in-world
spawn-point editor. Points persist per-map as JSON (`data/dbd/<map>_editorpoints.json`).
While any editor is open, round start is paused (`DBD_IsEditorActive` check in
`DBD_Think`). Editor points merge with hardcoded positions into the gen pool.
Net strings: `DBD_EditorToggle/Points/Hardcoded/Add/Remove/Clear/SetAng`.

## BSP static-prop system (`sv_bsp_static.lua`)

Parses the map's `sprp` (static-prop) game lump directly from the `.bsp` file to
find `dbd_generator.mdl` placements — these are the "real" DBD gen positions.
Used as a fallback when no hardcoded positions exist for a map. Can also rewrite
the lump to remove selected static props (prop_static can't be removed at
runtime). Results cached in `DBD_GEN_POSITIONS` and JSON
(`data/dbd/<map>_genpositions.json`).

## Common edits & where they live

| Want to... | Edit |
|------------|------|
| Change round/prep/end timing | `cvRoundTime`/`cvPrepTime`/`cvEndTime` ConVars (init.lua) |
| Change gens required/max | `dbd_generators_required`/`dbd_generators_max` (sv_generators.lua) |
| Change repair rates | `dbd_repair_rate`/`dbd_ai_repair_rate` (sv_generators.lua) |
| Add a new map's gen positions | `DBD_MAP_GEN_POSITIONS` table (sv_bsp_static.lua) |
| Change survivor count per round | the `for i = 1, 4 do` loop in `DBD_StartRound` |
| Change killer/survivor roster | `GM.DBD_Killers`/`GM.DBD_Survivors` (shared.lua) |
| Change who the player controls | the `survivorPly`/volunteer logic in `DBD_StartRound` |
