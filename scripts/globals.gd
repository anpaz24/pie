extends Node


var speed_multiplier := 1
const BASE_SCROLL_SPEED := 150
var scroll_speed := BASE_SCROLL_SPEED * speed_multiplier
const BASE_PLAYER_SPEED := 300
var player_speed := BASE_PLAYER_SPEED * speed_multiplier
var start_lives = 3
var lives = start_lives


func reset_variables():
	speed_multiplier = 1
	scroll_speed = BASE_SCROLL_SPEED * speed_multiplier
	player_speed = BASE_PLAYER_SPEED * speed_multiplier
	lives = start_lives

func _player_speed_debuff():
	player_speed = player_speed/2
	
func _player_speed_undebuff():
	player_speed = player_speed/2
