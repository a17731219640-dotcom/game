extends CharacterBody2D
## Penguin Hop player — Godot 4.7 CharacterBody2D platformer controller.
## Pattern from the godot-2d-movement skill: set `velocity`, then call
## `move_and_slide()` once per `_physics_process()`. No `position +=`.
## Tuning knobs are the exports at the top; retune is a one-line change.

@export var speed := 260.0
@export var jump_velocity := -560.0

var start_position: Vector2


func _ready() -> void:
	start_position = position


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var dir := Input.get_axis("move_left", "move_right")
	if dir != 0.0:
		velocity.x = dir * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)

	move_and_slide()

	# Fell into the gap: respawn at the start, no game-over screen.
	if position.y > 720.0:
		position = start_position
		velocity = Vector2.ZERO
