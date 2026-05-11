extends CanvasLayer


@onready var title_screen = $TitleScreen
@onready var intro = $Intro
@onready var credits = $Credits


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	intro.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_title_start_button_pressed() -> void:
	intro.show()
	title_screen.hide()


func _on_intro_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_credits_button_pressed() -> void:
	credits.show()


func _on_credits_back_button_pressed() -> void:
	credits.hide()
