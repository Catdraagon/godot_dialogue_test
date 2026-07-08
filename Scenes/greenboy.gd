extends Area2D

func _ready():
	add_to_group("NPC")

func _process(delta) -> void:
	if GlobalFunctions.greenboy_animation:
		%AnimationPlayer.play(GlobalFunctions.greenboy_animation)
	else:
		%AnimationPlayer.stop()
