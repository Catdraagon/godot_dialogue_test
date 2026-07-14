extends Path2D

@export var player : Node

@onready var audio_player = %AudioStreamPlayer2D

func _process(delta: float) -> void:
	if player:
		var closest_point = curve.get_closest_point(player.global_position)
		
		audio_player.global_position = closest_point
