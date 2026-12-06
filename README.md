# Penguin Hop （企鹅跳跳）

A tiny Godot 4 platformer prototype: run, jump the ditch, bounce on the floating platform, reach the golden flag.

## How to play

- Open the project in Godot 4.7 and press Run.
- A / ← move left, D / → move right, Space jump, R restart.
- Fall in the ditch and you respawn at the start. The HUD shows your time.

## The level

Left bank → a 200px ditch (with a floating platform in the middle) → right bank with the finish flag.

## Status

Prototype — grey-box art (block penguin, green ground, gold flag), no sound, no save. Headless-verified on Godot 4.7: runs 600 frames with zero errors or warnings. Jump tuned so the middle platform (150px above ground) is reachable.

## Files

- `project.godot` — Godot 4.7 project
- `main.tscn` / `main.gd` — level and game logic
- `player.gd` — run/jump movement (CharacterBody2D)
