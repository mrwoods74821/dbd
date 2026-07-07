# DBD Gamemode - Completion Roadmap

Status of basic Dead by Daylight gameplay as of Jul 2026.
Existing: killer AI, survivor health states (healthy/injured/dying/dead),
generators, pallets, Mori, lockers, bloodlust, BSP static-prop editor,
terror-radius music, round state machine.

---

## Tier 1 - Core loop is broken without these (highest priority)

### 1. Sacrifice Hooks (THE killer objective)
No entity, no model, no code. Killers can only Mori (gated) or let survivors
bleed out (~4 min, `status.lua:83` DyingTimeDefault). In real DBD, hooking
survivors 3 times is how killers win.
Scaffolding already present:
- `SoundsHooked` slot in `sounds.lua:18` (placeholder `common/NULL.wav`)
- `DBD.SurvivorHooked` anim event in `init.lua:44`
Needs:
- [ ] `dbd_hook` entity with HookStage states: None -> Sacrifice -> Struggle -> Sacrificed
- [ ] Hook spawn logic (per-map hardcoded + editor, mirror `DBD_GetGenPositions`)
- [ ] Integrate into `DBD_CheckWin` (`sv_round.lua:196`) - sacrificed = dead

### 2. Pickup & Carry
No code in `npc_drg_dbdkiller_base.lua`. Killer must pick up a downed survivor,
carry to hook, hang them. Downed state already exists (`DoDyingState`).
Needs:
- [ ] `ENT:PickupSurvivor(surv)` / carry state on killer base
      (slowdown while carrying, drop-on-stun)
- [ ] Wiggle/struggle meter on carried survivor
      (other survivors can bodyblock to force drop)
- [ ] `ENT:HookSurvivor(hook)` interaction (in range of `dbd_hook`, play anim)

---

## Tier 2 - Existing systems don't connect to the round

### 3. AI survivors never pathfind to generators
`AI_FindObjectives()` (`ai.lua:726`) ONLY searches for injured survivors to heal.
`DBD_MonitorGenerators` (`sv_generators.lua:392`) gives passive repair IF an AI
survivor happens to stand still near a gen, but they never choose to go to one.
With only 1 human playing killer, generators will essentially never complete.
- [ ] Extend `AI_FindObjectives` to find incomplete `sent_dbd_generator`
- [ ] Add patrol/repair objective so AI walks to and stands at a gen

### 4. Pallets aren't spawned and can't be used by AI
Two problems in `dbd_pallet/init.lua`:
- `Drop()` only triggered by `PlayerUse` hook (`init.lua:15`) - only possessed
  survivors can drop pallets. Unpossessed AI calls `AI_Vault()` (`ai.lua:594`)
  which vaults obstacles but never drops a pallet.
- No `DBD_SpawnPallets()` equivalent to `DBD_SpawnGenerators()`. Pallets never
  spawn at round start.
- [ ] Pallet spawn logic (per-map hardcoded positions + editor)
- [ ] AI pallet-drop decision (drop when killer close behind)

### 5. Hatch (implemented)
- [x] `dbd_hatch` entity (`entities/entities/dbd_hatch/`)
- [x] Spawn when only 1 survivor remains, with flat-ground / clearance validation
- [x] Opens automatically, emits ambience/tinker sounds, and allows instant escape
- [x] Possessed killer can close the hatch (`killerclose` animation + shut sounds)
- [x] Last AI survivor paths to the hatch as an objective

---

## Tier 3 - Needed for faithful DBD feel

### 6. Exit gate switches are fake
`DBD_SpawnEscapeZones` (`sv_generators.lua:428`) picks two far-apart spawn
points as escape coordinates - walking within 120 units auto-escapes
(`DBD_MonitorEscape:460`). Real DBD has physical lever switches with a ~3s
channel time after gens are powered.
- [ ] Replace coordinate-zones with real lever switch entities
- [ ] Channel time on switch, gates open for a time window

### 7. Killers can't break pallets/walls (player-driven)
`dbd_pallet:Destroy()` exists (`init.lua:320`) but only reachable via damage.
Possessed killer has no "break pallet" interaction wired up.
- [ ] Add break-pallet bind/interaction to possessed killer base

---

## Tier 4 - Polish (not required for "basic")

- [ ] Totems (hex/boon/cleansing)
- [ ] Basement (basement hook set, basement entity)
- [ ] Chest searches / items
- [ ] Perks
- [ ] Killer's "break generator" regression kick

---

## Recommended order of work

1. Hooks + pickup/carry (Tier 1) - without this, killers have no win condition
2. AI generator pathfinding (Tier 2) - without this, survivors can't win solo
3. Pallet spawning + AI pallet use (Tier 2) - without this, chases have no structure
4. Hatch (Tier 3) - small, model already exists
5. Exit gate switches (Tier 3) - replace coordinate-zones with real levers

Tiers 1+2 alone would make the basic DBD loop functional for both
solo (1 killer vs AI) and multiplayer.
