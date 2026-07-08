extends Node

var dialogue_script : Resource
var dialogue_active : bool = false
@onready var talk_cooldown_timer : Resource = load("res://dialogue_cooldown_timer.tscn")

var timer_active : bool = false

var player_tint : Color = Color(1, 1, 1, 1)
