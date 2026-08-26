extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		print("птица коснулась стены!")
		body.die()
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
