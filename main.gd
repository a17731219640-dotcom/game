extends Node2D
## Penguin Hop — main scene: timer HUD, goal handling, restart.
## Core loop: run right, jump the gap, touch the gold flag. R restarts.

@onready var hud: Label = $HUD/Hint
@onready var result: Label = $HUD/Result

var elapsed := 0.0
var finished := false


func _ready() -> void:
	result.visible = false
	hud.text = "A / ← 左走   D / → 右走   空格跳   R 重开"


func _process(delta: float) -> void:
	if finished:
		return
	elapsed += delta
	hud.text = "时间 %.1fs   A / ← 左走   D / → 右走   空格跳   R 重开" % elapsed


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()


func _on_goal_body_entered(body: Node2D) -> void:
	if finished:
		return
	if body is CharacterBody2D:
		finished = true
		result.text = "到了！用时 %.1fs，按 R 再来一次" % elapsed
		result.visible = true
