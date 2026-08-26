extends Button


func _on_pressed() -> void:
	Global.pipes_passed = 0	
	get_tree().change_scene_to_file("res://scenes/main.tscn")
