extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -150.0

var fall_time = 0.0
var fall_sound_played = false
var is_dead = false
var dead_texture = preload("res://assets/dead_bird_1.png")

func die() -> void:
	is_dead = true
	print("die вызван!")
	$Sprite2D.texture = dead_texture


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		#get_tree().paused = false
		velocity.y = JUMP_VELOCITY
	if velocity.y > 0:
		fall_time += delta
		if fall_time > 0.5 and not fall_sound_played:
			$AudioStreamPlayer2D.play()
			fall_sound_played = true
	else:
		fall_time = 0.0
		fall_sound_played = false

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if position.y > 650:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	if is_dead:
		velocity += get_gravity() * delta 

	move_and_slide()
