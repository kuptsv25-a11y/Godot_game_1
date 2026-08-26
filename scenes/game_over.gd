extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Control3/Label.text = str(Global.score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
