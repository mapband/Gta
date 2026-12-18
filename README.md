# GTA City Prototype

A first-person, single-player open-city prototype built on top of the Godot PhysX example project.

## Foundation

This game is intended to extend [uno1982/godot-physx-example](https://github.com/uno1982/godot-physx-example). That repository is a Godot 4.x PhysX test project, not a finished game. Its physics scenes and scripts are the intended source foundation for later vehicles, ragdolls, destruction, and other advanced systems.

The upstream project is MIT licensed. Keep its original license and third-party asset notices when importing or copying its files.

## Engine requirement

This project selects the PhysX 3D physics backend. It requires a custom Godot editor/runtime built with the upstream author's godot_physx module. A stock Godot download will not include that backend. See the upstream README for the matching Godot branch and build requirements.

## Current prototype

- First-person WASD movement, mouse look, sprint, and jump
- Procedurally generated compact city blockout
- Placeholder service buildings
- Basic civilian placeholder population
- PhysX selected as the 3D physics backend

## Controls

- WASD: move
- Mouse: look
- Shift: sprint
- Space: jump
- Escape: release mouse; click to recapture

## Open

Open this folder with the custom Godot build described above and run res://scenes/main.tscn.

## Roadmap

1. Integrate and validate upstream PhysX demo scenes and reusable assets.
2. Add NPC navigation, civilian routines, gangs, and territory ownership.
3. Add police response and a wanted level.
4. Add drivable vehicles using the upstream vehicle examples.
5. Add mission flow, weapons, save/load, and military factions/bases.

This is an early blockout, not a finished GTA-scale game.
