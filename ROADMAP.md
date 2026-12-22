# Roadmap

This roadmap reflects the current project direction and the files present at the last review (2026-12-20). It is a working guide, not a fixed specification. Keep systems original to Asylum: Zombie Survival; use genre conventions only as broad inspiration and independently design their names, presentation, and behavior.

## 1. Validate the current prototype

- Open/import the project in the declared Godot 4.7 environment and resolve any parse, resource, or plugin errors.
- Play the main world scene and verify player movement, collision, stair handling, lighting, zombie detection, navigation, and animation transitions.
- Confirm navigation coverage around the assembled room and whether the zombie can reach the player through intended routes.
- Check scene collision layers/masks, attack area size, navigation agent settings, and player/zombie collision behavior in the editor and at runtime.

## 2. Finish the core player/enemy loop

- Add a clearly defined player health and damage response.
- Decide how zombie attacks apply damage and when; connect attack animation timing to that decision.
- Complete zombie attack, hurt, and death behavior, including transitions after animations and cooldown handling.
- Add safe handling for a missing/replaced player reference and for unreachable/finished navigation paths.
- Tune movement, attack range, cooldown, and animation timing through playtests.

## 3. Build a small playable survival slice

- Add an original enemy spawning and round progression system.
- Add an initial weapon and reliable hit/damage feedback.
- Add a simple points/progression loop if it supports the desired play experience.
- Make one small route or area transition playable, then test the full loop from start through survival and failure/restart.

## 4. Grow progression and environment systems

- Develop unlockable areas and economy rules around the asylum layout.
- Design an original power restoration objective, including its components, interactions, feedback, and effect on the environment.
- Develop weapon variety and upgrade mechanics with original names, visuals, and interaction flow.
- Expand the level with navigation-aware spaces, environmental storytelling, lighting states, and atmospheric audio.

## 5. Improve presentation and content

- Add player feedback/UI for health, rounds, points, interaction prompts, and other confirmed game needs.
- Add sound effects, music/ambience, and readable audiovisual feedback.
- Profile performance as scene complexity and enemy counts grow; optimize only where measurements show a need.
- Track asset sources and licenses as content is added.

## 6. Consider multiplayer after the single-player loop is stable

- Treat cooperative multiplayer as a planned direction, not an implemented capability.
- Before building it, decide authority, replication, player ownership, enemy simulation, and synchronization for progression/interactions.
- Prototype the smallest networked slice and verify it before expanding to the README's 2–4 player target.

## Completion criteria for roadmap items

Mark a feature complete only after it has been implemented and verified in the project. Record what was checked and any known limitations in `PROJECT_STATUS.md` or `BUGS.md` as appropriate.
