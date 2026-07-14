extends CharacterBody2D

@export var speed = 600.0

@export_group("Dialogue Scripts")
@export var beaver : Resource
@export var green_beaver : Resource
@export var default_dialogue : Resource
@export var king_dialogue : Resource
@export var chonk_dialogue : Resource

var dialogue_availible : bool = false

var npc_name : String

var npc_in_range : bool = false

var label_text : String

func _physics_process(delta: float) -> void:
	
	if Globals.dialogue_active == true:
		return
	
	var direction : Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	
	if Input.is_action_just_pressed("ui_accept") and dialogue_availible == true:
		print("ballooooooooon")
		dialogue_availible = false
		var dialogue_resource : Resource
		if npc_name == "BeaverNPC":
			dialogue_resource = beaver
		elif npc_name == "GreenNPC":
			dialogue_resource = green_beaver
		elif npc_name == "BeaverKingNPC":
			dialogue_resource = king_dialogue
		elif npc_name == "ChonkyBeaver":
			dialogue_resource = chonk_dialogue
		else:
			dialogue_resource = default_dialogue
			
		Globals.dialogue_script = dialogue_resource
		
		%ExampleBalloon.show_example_dialogue_balloon(dialogue_resource, "start")
		#TODO: spawn dialogue balloon here
	
	label_text = "Dialogue active: " + str(Globals.dialogue_active) + "\nNPC in range: " + str(npc_in_range) + "\nNPC name: " + npc_name + "\nDialogue Availible: " + str(dialogue_availible) + "\nTimer: " + str($DialogueCooldownTimer.time_left) + "\nTimer is stopped: " + str($DialogueCooldownTimer.is_stopped()) + "\nGlobal timer active: " + str(Globals.timer_active)
	$DebugText.text = label_text
	
	modulate = Globals.player_tint
	
	if $DialogueCooldownTimer.is_stopped():
		$DialogueSensor.monitoring = true
	
	move_and_slide()


func _on_dialogue_sensor_area_entered(area: Area2D) -> void:
	print("area sensed")
	if area.is_in_group("NPC"):
		npc_in_range = true
		print("NPC sensed")
		print("NPC name: ", area.name)
		dialogue_availible = true
		npc_name = area.name

func _on_dialogue_sensor_area_exited(area: Area2D) -> void:
	print("area exited")
	if area.is_in_group("NPC"):
		npc_in_range = false
		print("NPC", area.name, "not in range")
		dialogue_availible = false
		print("Dialogue not availible")
		npc_name = ""


func _on_dialogue_cooldown_timer_timeout() -> void:
	print("timer stopped")
	Globals.timer_active = false
	$DialogueSensor.monitoring = true
	print("timer over")
	if npc_in_range:
		print("Dialogue availible")
		dialogue_availible = true
