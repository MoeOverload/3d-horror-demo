# Project Status

Last reviewed: 2026-12-20

## Project snapshot

- Project name: Asylum: Zombie Survival (Godot project setting: `3d horror demo`).
- Engine feature version declared in `project.godot`: Godot 4.7.
- Renderer: Forward+.
- Physics backend configured: Jolt Physics.
- Main scene: `scenes/world.tscn`.
- Primary game code currently lives in `scripts/player.gd` and `scripts/zombie_nurse.gd`.
- Terrain3D is included as an editor plugin with bundled demo content. The demo scripts and scenes are plugin examples, not evidence that those systems are part of the asylum game.

## What exists in the project

- A world scene with a `WorldEnvironment`, player instance, navigation region, assembled starting area, attached admin office prototype, and one zombie nurse instance.
- `scenes/Building1Scenes/AdminOffice/admin_office.tscn` extends the starting room through its east doorway. The room is six 4 m panels long by three panels wide. It reuses existing floor/wall pieces and desk, computer, chair, and shelf props. It has a future stairs doorway on the east side and a future clinic doorway on the south side; schematic gameplay markers are not included.
- Modular scenes for floors, walls, windows, pillars, a transition door, and furniture props.
- Imported building and prop models, a zombie nurse character model, and material textures.
- A first-person player scene with a capsule body, head/camera, camera-mounted spotlight, and stair-related raycasts.
- A zombie scene with a `CharacterBody3D`, model and skeleton, `AnimationPlayer`, `NavigationAgent3D`, attack `Area3D`, and cooldown `Timer`.
- A serialized navigation mesh on the world's `NavigationRegion3D`, configured to use geometry from the `navigation_source` group. The starting area and admin office are both in that group.
- The navigation mesh has been rebaked to cover the office. A bidirectional `NavigationLink3D` bridges the baked doorway gap between the starting area and office; a runtime map query returned a path across it.

## Implemented behavior visible in game scripts

### Player

- Mouse look: body yaw and head pitch clamped to ±85 degrees.
- WASD movement using the configured `move_forward`, `move_back`, `move_left`, and `move_right` actions.
- Gravity and `move_and_slide()` collision movement.
- A raycast-based stair step adjustment attempt.
- A camera-attached spotlight is present. No flashlight toggle is visible in `player.gd`.

### Zombie

- State enum: `IDLE`, `CHASE`, `ATTACK`, `HURT`, `DEATH`.
- Idle stops velocity and then switches to chase if the cached player reference exists.
- Chase updates a navigation target, follows the next path point, and turns toward movement direction.
- The attack area can set the state to attack and play the `Attack` animation when a qualifying player body enters and the cooldown permits it.
- A one-shot 1.5 second timer resets the `can_attack` flag.
- The zombie scene includes animation clips `Attack`, `Bite`, `Death`, `Hit`, `Idle`, `Run`, `Scream`, and `Walk`. The script visibly calls `Idle`, `Run`, and `Attack`.

## Not implemented or not evidenced by current game scripts

The following are described as goals in `README.md`, but no corresponding game-specific implementation was found in the inspected scripts/scenes:

- Round manager, wave progression, and enemy spawning.
- Player health, incoming damage, death, or respawn.
- Weapon handling, weapon damage, purchases, or upgrades.
- Points/economy and purchasable area progression.
- Power restoration objectives, generator components, or switch logic.
- Cooperative multiplayer.
- A complete zombie attack/damage loop, hurt response, or death behavior.
- Player movement animations or an explicit flashlight control system.

This is a file-based status, not a runtime verification that no behavior exists elsewhere in uninspected plugin or imported resources.

## Current maturity

The project is an early prototype: environmental scene assembly now includes the starting room and an admin office prototype, while basic movement and a single zombie's navigation/state/animation scaffold are present. A brief main-scene runtime check rendered the world; headless loading returned exit code 0. The headless editor did report Terrain3D extension/DLL loading and user editor-settings save errors, so this does not establish a clean editor import. The README describes most full survival gameplay as planned.
