extends Node


@onready var timer : Timer = $CountdownTimer
@onready var timer_label: Label = %TimerLabel
var sec = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_countdown_timer_timeout() -> void:
	sec+=1
	timer_label.text = str(sec)
