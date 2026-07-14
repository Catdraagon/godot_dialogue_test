extends Node2D

func _ready():
	Engine.time_scale = 1

func _process(delta) -> void:
	if Input.is_action_just_pressed("ui_escape"):
		get_tree().quit()
