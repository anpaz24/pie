extends Node2D


@onready var timer = $CountdownTimer
@onready var timer_label = %TimerLabel
@onready var life_label = %LifeLabel
@onready var user_interface = $UserInterface
var sec = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.time_scale = 1
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	life_label.text = "Lives: " + str(Globals.lives)
	if Globals.lives == 0:
		user_interface.game_over()


func _on_countdown_timer_timeout() -> void:
	sec+=1
	timer_label.text = "You have survived " + str(sec) + " seconds"
