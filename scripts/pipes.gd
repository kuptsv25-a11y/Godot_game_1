extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	#position.x = randf_range(400, 500)
	position.y = randf_range(100, 300)
	position.x = 400
	
	var offset = randi_range(-20,20)
	$Area2D/PipeGreen.position.y += offset
	$Area2D/PipeGreen2.position.y -= offset
	$Area2D/CollisionShape2D.position.y -= offset
	$Area2D/CollisionShape2D2.position.y += offset
	
	
	 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -=1
	if position.x < -40:
		queue_free()
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("столкновение с: ", body.name)
	if body.name == "player":
		Global.score -= 1
		$AudioStreamPlayer2D2.play()
		await $AudioStreamPlayer2D2.finished
		#get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Global.score += 1
		$AudioStreamPlayer2D.play()
		print("Пролётов: ", Global.score)
