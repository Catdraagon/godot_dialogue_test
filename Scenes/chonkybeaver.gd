extends Area2D

func _ready() -> void:
	add_to_group("NPC")

func _process(delta: float) -> void:
	if GlobalFunctions.chonk_animation:
		%AnimationPlayer.play(GlobalFunctions.chonk_animation)
	elif !GlobalFunctions.chonk_animation:
		%AnimationPlayer.stop()
