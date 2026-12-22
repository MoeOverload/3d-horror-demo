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

- A world scene with a `WorldEnvironment`, player instance, navigation region, assembled starting area, and one zombie nurse instance.
- Modular scenes for floors, walls, windows, pillars, a transition door, and furniture props.
- Imported building and prop models, a zombie nurse character model, and material textures.
- A first-person player scene with a capsule body, head/camera, camera-mounted spotlight, and stair-related raycasts.
- A zombie scene with a `CharacterBody3D`, model and skeleton, `AnimationPlayer`, `NavigationAgent3D`, attack `Area3D`, and cooldown `Timer`.
- A serialized navigation mesh on the world navigation region, configured to use geometry from the `navigation_source` group. The starting area is in that group.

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

The project is an early prototype: environmental scene assembly and basic movement are present, and a single zombie has an initial navigation/state/animation scaffold. The README also describes most full survival gameplay as planned. No runtime playtest or clean import/build was performed for this status snapshot.
