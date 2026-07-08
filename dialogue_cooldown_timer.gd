extends Timer

func _process(delta: float) -> void:
	if Globals.timer_active == true:
		start()
		Globals.timer_active = false
	#elif Globals.timer_active == false:
		#stop()
		#print("Timer stopped")
