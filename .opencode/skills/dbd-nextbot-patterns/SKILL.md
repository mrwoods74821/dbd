---
name: dbd-nextbot-patterns
description: DrGBase NextBot patterns used by DBD killers and survivors — the Custom_ override hooks, health states, AI objective system, melee/lunge, Mori, bloodlust, doors, lockers, vaulting, and how to subclass the killer/survivor bases. Use when editing npc_drg_dbdkiller_base.lua, npc_drg_dbd*.lua killers, drgbase_nextbot_dbdsurvivor/* files, or adding a new killer/survivor. Front-loads: Custom_, CustomInitialize, CustomThink_AIEnabled, HealthState, DoDyingState, AI_FindObjectives, PerformMori, BloodLust, PossessionBinds, drgbase_nextbot, DrGBase.AddNextbot.
---

# DBD NextBot Patterns (Killers & Survivors)

All NPCs derive from DrGBase's `drgbase_nextbot`. Two base classes exist; concrete
killers/survivors subclass them. The key pattern: **bases define `Custom_*` hooks
that subclasses override** instead of redefining the base method.

## Class hierarchy

```
drgbase_nextbot                  (DrGBase framework, in ext/)
├── npc_drg_dbdkiller_base       (gamemode killer base — single file)
│   ├── npc_drg_dbdtrapper
│   ├── npc_drg_dbdhillbilly
│   ├── npc_drg_dbdwraith
│   ├── npc_drg_dbdnurse
│   └── npc_drg_dbdhuntress
└── drgbase_nextbot_dbdsurvivor  (survivor base — multi-file folder ENT)
    ├── npc_drg_dbd_s01_dwight .. s05_nea
```

**File guard**: every nextbot file starts with `if not DrGBase then return end`.
**Registration**: killer files end with `AddCSLuaFile()` + `DrGBase.AddNextbot(ENT)`.

## Killer base (`npc_drg_dbdkiller_base.lua`)

Single file, ~1,084 lines, all SERVER code inside `if SERVER then`. Key subsystems:

### Custom_ hooks (override these in subclasses)
- `ENT:CustomInitialize_Personal()` — subclass init (spawn trap inventory, set models, etc.)
- `ENT:Custom_StartMeleeAttack()` — per-killer attack sound/effect
- `ENT:Custom_KickOpenDoor(v)` — door-break flair
- `ENT:Custom_LockerOpen()` — locker-search flair
- `ENT:Custom_Stun()` — stun sound/effect
- `ENT:Custom_PlaySequence(anim, playback)` — wraps `PlaySequenceAndWait` in `ReactInCoroutine`
- `ENT:CustomThinkFuncs()` — additional per-frame logic (empty in base)
- `ENT:CustomAIEnabledFuncs()` — additional AI-enabled per-frame logic (empty in base)
- `ENT:Custom_OnTookDamage()` — damage reaction flair

### Think structure
`ENT:BehaveUpdate()` → `ENT:CustomThink_AIEnabled()` runs every frame (if AI not
disabled), calling in order: `MoriChecks`, `PossessorMeleeCode`,
`PrepareMeleeAttack`, `DoMeleeDamage`, `CancelMeleePossessor`, `OpenDoors`,
`SearchForLockedDoor`, `MissMeleeAttack`, `DoEnemyPoseParameters`,
`OpenTargetedLocker`, `MeleeFaceEnemy`, `CustomAIEnabledFuncs`. A limited
`LimitedThinkCD` (0.6s) block runs `JumpClimbRestrictions`, `BloodLust`,
`FootstepSurfaceCode`, `CancelLockerSearchChecks`.

`ENT:CustomThink()` (runs regardless of AI state): `DBDBreathSound`,
`DBDNetworkValues`, `DBDDoorPopup`, `DBD_PersonalNV`, `DBD_StuckDetection`,
`CustomThinkFuncs`, `Custom_StuckDrainPassive`.

### Melee / lunge
`PrepareMeleeAttack` (AI) and `PossessorMeleeCode` (possessed) both gate on
`CanMelee && !IsMeleeBusy && !IsKicking && CurTime() > MeleeCD`. Lunge temporarily
adds `LungeSpeedAdd` to run/walk speed for `LungeTime`. `MeleeHitSpeedDecrease`
slows on hit. `DoMeleeDamage` applies `MeleeDamage` (default 50) in range.

### Mori (kill downed survivor)
`MoriChecks` scans `ents.FindByClass("npc_drg_dbd_s*")` within 75 units. If a
survivor `IsMoriable()` (downed + on ground + `DrGBaseDowned >= MoriTreshold`)
and the possessor holds `IN_ATTACK` (or AI auto-triggers), `PerformMori(v)` runs.
Survivor-side `ENT:DoMori(moriAnim)` plays the animation sequence and kills after
its duration.

### Bloodlust
After chasing an enemy for `BloodlustTime` (10s) without breaking, gain a charge
(up to `MaxBloodlustCharges` = 3), adding `BloodlustSpeedAdd` (14) per charge to
run/walk speed. `ResetBloodLust` on stun, lost enemy, or melee hit.

### Stun
`OnTookDamage`: if `ShouldStun(dmg)` (DMG_CRUSH, DMG_BLAST if `AllowBlastStun`,
or generic chance-based) and past `StunCD`, plays "Stun" sequence, ends melee,
resets bloodlust, sets `MeleeCD` +2.8s.

### Doors & lockers
- `OpenDoors`: auto-opens `prop_door_rotating`/`func_door*` in range; kicks if locked.
- `SearchForLockedDoor` + `KickOpenDoor`: kicks locked doors, spawns a physics
  prop clone that flies forward, removes original.
- `FindLocker`/`OpenTargetedLocker`/`OpenLocker`: searches `prop_vehicle_prisoner_pod`
  with the DBD locker model, plays "Search"/"SearchAttack" sequence, calls
  `lock:SearchEmpty(self)` or `lock:SearchFound(self)` (defined in sh_dbd_lockers.lua).

### Stuck detection
`DBD_StuckDetection`: if `loco:IsStuck()`, accumulates `StuckTokens`; at 22,
unsticks via velocity nudge + collision group flip + `ClearStuck()`.
`Custom_StuckDrainPassive` bleeds tokens off over time.

### Possession input map (killers)
Killer base doesn't use `PossessionBinds`; instead it polls possessor keys in
`CustomThink_AIEnabled`/`DBDDoorPopup`/`DBDNetworkValues`:
- `IN_ATTACK` → melee (`PossessorMeleeCode`) or Mori (`MoriChecks`)
- `IN_JUMP` → door/locker interaction when looking at one (`DBDDoorPopup`)
- Power abilities are per-subclass (Trapper trap-place, Huntress hatchet, etc.)

## Survivor base (`drgbase_nextbot_dbdsurvivor/`)

Multi-file folder ENT. `init.lua` AddCSLuaFile+s and include`s all parts:

| File | Contents |
|------|----------|
| `shared.lua` | ENT table: stats, `DBDKillers`/`DBDObjects`/`DBDSurvivors` tables, `HealthState`, AI ranges, movement speeds, `PossessionBinds`, `PossessionViews`, healing/objective/vault fields. Also `PossessorView`/`GetPossessorPos`. |
| `init.lua` | `CustomInitialize`, `CustomThink` (calls all per-frame fns), `OnAnimEvent` (sound events), `SetCustomSettings` (reads ConVars), DrGBase hooks (`OnPossessed`/`OnTakeDamage`/`OnFatalDamage`/`OnDowned`/`OnDeath`/`OnLandOnGround`/`OnHealthChange`), `DoDamageReaction`, `PossessorControls`, `UpdateCrouching`, `UpdateMovementAnimations`, `UpdateNetworkValues`. |
| `ai.lua` | `HandleEnemy`, `OnAvoidAfraidOf` (dead-end escape logic), `OnIdleAfraidOf`, `UpdateAI`, `OnSight`/`OnSpotted`/`OnNewEnemy`/`OnLastEnemy`, `BehaveUpdate`, `CustomThink_AIEnabled`, `AI_Vault`, **`AI_HandleObjectives`**, **`AI_FindObjectives`**, `AI_HasObjective`, `AI_AbandonObjective`, `AI_GoToTeammate`. |
| `status.lua` | Health states: `DoHealthyState`/`DoInjuredState`/`DoDyingState`/`UpdateDyingState`, `IsMoriable`, `DoMori`. |
| `actions.lua` | Vault/jump/heal action implementations. |
| `sounds.lua` | Sound tables (`SoundsDying`, `SoundsHooked`, etc.) + emit functions. |

### Health states (`status.lua`)
`"healthy"` → `"injured"` (half health) → `"dying"` (downed, godmode, crawl) →
`"dead"`. `DoDyingState(dmg)` picks a directional down animation based on damage
source position. `UpdateDyingState` bleeds out 1hp/sec (`DyingTimeDefault`=240s),
auto-recovers `HealProgress` to `RecoverCap` (95), kills in `trigger_hurt` zones.
`IsMoriable()` = on ground + dying + `DrGBaseDowned >= MoriTreshold`.

### AI objective system (`ai.lua`) — IMPORTANT, currently incomplete
- `AI_HandleObjectives`: if has objective, validate it (abandon if invalid/timeout);
  if objective is an injured teammate, path to them and heal; if it's a possessed
  survivor and self is injured, path to them to request healing.
- `AI_FindObjectives` (**only searches for injured survivors to heal** — this is
  the gap noted in TODO.md): scans `ents.GetAll()` for injured/dying survivors
  within healer cap, sorts by distance, picks closest. **Does NOT find generators.**
- Adding generator pathfinding here is a Tier-2 roadmap task.

### Avoidance / dead-end logic (`OnAvoidAfraidOf`)
Complex: traces escape direction, detects dead-ends, picks `PotentialEscapePos`
via navmesh sampling with random side offsets, handles "enemy too close" by
tracing left/right and dodging. Also crouches to hide when enemy isn't targeting self.

### Vaulting (`AI_Vault`)
When `!CanJump` (blocked) and an obstacle trace hits, calls `Vault()` with
`VaultSlow`/`VaultMid`/`VaultFast` based on speed. `VaultShockTime` (2.5s)
cooldown after vaulting.

### Possession binds (`shared.lua` PossessionBinds)
- `IN_JUMP` → jump if `CanJump`, else `Vault()`
- `IN_ATTACK` → empty (subclass-specific)
- `KEY_2` → "ComeHere" gesture, `KEY_3` → dialogue menu
- Survivors use `PossessionViews`: preset 1 = third-person (offset + distance =
  `DBD_RANGE_METER`), preset 2 = first-person (`eyepos = true`).

### Per-frame (`CustomThink` in init.lua) runs:
`DoEnemyPoseParameters`, `IdleSound`, `LeaveBloodTrail`, `UpdateDyingState`,
`UpdateMovementAnimations`, `UpdateNetworkValues`, `HandleStuck`,
`PossessorControls`, `UpdateCrouching`, `UpdateInteractableObject`,
`HandlePossessorInteraction`, `UpdateHealProgress`, `UpdateCurrentAction`,
`UpdateAfterVaultFall`.

### ConVar-driven stats (`SetCustomSettings`)
If `dbd_survivor_server_setup` is off, reads the **spawning player's** client
ConVars (`ply:GetInfoNum("dbd_survivor_*")`); else reads server ConVars. Covers
health, speeds, dying time/recover, healing, jump, fall stagger, doors, climbing,
blood trail, mori, chase scream, AI speak chance.

## Adding a new killer

1. Create `entities/entities/npc_drg_dbd<name>.lua`.
2. `ENT.Base = "npc_drg_dbdkiller_base"`. Set `Models`, `PrintName`, `Category`,
   `Factions`, stats (speeds, melee, `WipeLimit`/`WipeTime`).
3. Override `Custom_*` hooks for your power/attacks.
4. Add to `GM.DBD_Killers` in `shared.lua`.
5. End file with `if not DrGBase then return end` guard at top, `AddCSLuaFile()`
   + `DrGBase.AddNextbot(ENT)` at bottom.

## Adding a new survivor

1. Create `entities/entities/npc_drg_dbd_s<NN>_<name>.lua`.
2. `ENT.Base = "drgbase_nextbot_dbdsurvivor"`. Set model, sounds, `Woman` flag,
   `Footwear`, dialogue tables.
3. Add to `GM.DBD_Survivors` in `shared.lua`.
4. Same file guard + `DrGBase.AddNextbot(ENT)`.

## Performance note

`MoriChecks` and several survivor AI funcs call `ents.FindByClass` /
`ents.FindInSphere` / `ents.GetAll()` every Think. Fine for 1 killer + 4
survivors, but keep in mind when scaling.
