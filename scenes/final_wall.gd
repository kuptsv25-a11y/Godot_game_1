extends Node2D

func _ready() -> void:
	position.x = 600
	position.y = 0

func _process(delta: float) -> void:
	position.x -= 1
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.die()
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
