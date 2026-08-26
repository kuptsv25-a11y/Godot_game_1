extends Node2D


var scene = preload("res://scenes/pipes.tscn")
var wall_scene = preload("res://scenes/final_wall.tscn")
var final_pipe_spawned = false
@onready var music = $AudioStreamPlayer2D3 

func _ready() -> void:
	var instance = scene.instantiate()
	add_child(instance)

	get_tree().paused = true
	print(music.stream)
	print("ready выполнен, пауза: ", get_tree().paused)
	



func _process(delta: float) -> void:
	var current_time = music.get_playback_position()
	$CanvasLayer/Label.text = "Pisteet: " + str(Global.score)
	if Input.is_action_just_pressed("jump") and get_tree().paused:
		get_tree().paused = false
		music.play()
		music.finished.connect(_on_audio_stream_player_2d_3_finished)
		
	if (current_time >= 25 and current_time <= 43) or (current_time >= 70 and current_time <= 90) or (current_time >= 125 and current_time <= 163):
		$Timer.wait_time = 2.0
	else:
		$Timer.wait_time = 3.0
	if current_time >= 161.0 and not final_pipe_spawned:
		final_pipe_spawned = true
		spawn_final_wall()

func _on_timer_timeout() -> void:
	var instance = scene.instantiate()
	add_child(instance)
	
func spawn_final_wall() -> void:
	final_pipe_spawned = true
	$Timer.stop() 
	var wall = wall_scene.instantiate()
	add_child(wall)

func _on_audio_stream_player_2d_3_finished() -> void:
	await get_tree().process_frame
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	
