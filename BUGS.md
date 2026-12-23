# Bugs and Verification Notes

Last reviewed: 2026-12-20

These findings come from static inspection of `scripts/zombie_nurse.gd`, `scripts/player.gd`, and the related scenes/configuration, plus a short headless main-scene run on 2026-12-22. The headless run exited with code 0 but could not write Godot's user log. The headless editor also reported Terrain3D extension/DLL loading and editor-settings save errors. Gameplay behavior still needs in-game verification.

## Confirmed incomplete behavior in inspected code

### Zombie attack state does not resolve

`handle_attack()` is empty. On attack-area entry, the script sets `ATTACK`, plays the 1.4 second `Attack` clip, starts the 1.5 second cooldown, and disables `can_attack`. The attack animation can finish before the cooldown. The timeout only resets `can_attack`; it does not transition state or trigger another attack. If the player stays in the area, there may be no new `body_entered` event, leaving the zombie in `ATTACK` after the animation ends.

### Hurt and death states have no behavior

`handle_hurt()` and `handle_death()` are empty, and no inspected code transitions into `HURT` or `DEATH`. The scene has `Hit` and `Death` clips, but the script does not call them.

### No visible damage/health implementation

The attack area handler changes state and starts an animation/cooldown, but does not apply damage. The inspected player script has no health or damage handler. A complete combat loop is not present in these files.

## Suspected issues to test

### Cached player reference may stay null

The zombie caches the first node in group `player` once in an `@onready` expression. If no matching node is available then, it does not retry. Assigning `body = player` in the area signal handler changes only the local parameter; it does not update the cached `player` member.

### Chase may retain old horizontal velocity

`handle_chase()` returns when navigation is finished or the computed direction is very small without clearing velocity. `_physics_process()` still calls `move_and_slide()`, so the zombie may continue moving with its previous horizontal velocity.

### State signals can interrupt other states/animations

The attack-area exit handler sets `CHASE` without checking the current state. The next chase physics update plays `Run`, which can interrupt an `Attack` animation if the player exits the area early. Area entry also does not restrict the transition to a particular current state.

### Attack detection depends on effective collision settings

The zombie scene connects `body_entered`/`body_exited` and filters for the `player` group. The inspected scene text does not explicitly set the attack area's collision layer/mask or monitoring value. Verify effective settings and whether the player collision body is detected at runtime.

### Zombie traversal through the office doorway still needs an in-game check

The world navigation mesh was rebaked to include the admin office. The bake produced disconnected navigation polygons on either side of the starting-room doorway, so a bidirectional `NavigationLink3D` was added there. A headless runtime map query returned a 20-point path from the starting area into the office through the link. Verify that the zombie follows the link correctly during gameplay.

### Player movement slowdown is physics-tick dependent

The player uses `move_toward(velocity.x/z, 0, move_speed)` without multiplying the slowdown amount by `delta`. This can cause abrupt or tick-rate-dependent stopping. Verify feel at the configured physics rate.

### Stair step adjustment may snap unexpectedly

The player directly adjusts global Y using a raycast collision point and has no explicit maximum step-height limit in the script. Check raycast geometry and behavior on stairs, ledges, walls, and uneven collision meshes.

## Project/repository housekeeping

At the last status check, Git reported a modified `.gitignore`, an untracked `addons/terrain_3d/bin/~libterrain.windows.debug.x86_64.dll`, and no other status lines. The project-level `agents.md` is intentionally ignored by the newly added `/agents.md` rule. The untracked DLL's origin and whether it is needed are unknown; do not delete it without investigating and getting authorization.

## Verification checklist

- [ ] Import/open the project in Godot 4.7 and inspect the Output panel for errors/warnings.
- [ ] Run `world.tscn`; confirm the zombie scene and scripts load.
- [ ] Verify the attack Area3D detects the player under current collision layers/masks.
- [ ] Observe attack animation, cooldown, player staying in range, and player leaving/re-entering.
- [ ] Confirm navigation path behavior at target arrival, unreachable targets, and obstacles.
- [ ] Verify in gameplay that the zombie follows the navigation link through the starting-room doorway and into the admin office.
- [ ] Test player stopping and stair movement across representative geometry.
- [ ] Recheck Git status after any intentional project/tool use and identify generated files before cleanup.
