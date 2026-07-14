extends Control


func _on_play_pressed() -> void:
	%AnimationPlayer.play("fade_in")
	await %AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://Scenes/world.tscn")
	%ButtonSound.play()

func _on_exit_pressed() -> void:
	get_tree().quit()
	%ButtonSound.play()

func _on_how_to_play_pressed() -> void:
	if %ControlLabel.visible:
		%ControlLabel.visible = false
	else:
		%ControlLabel.visible = true
	%ButtonSound.play()
