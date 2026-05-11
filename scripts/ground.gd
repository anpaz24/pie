extends AnimatableBody2D


var scroll_speed = 	Globals.scroll_speed
const WIDTH = 1150


func _physics_process(delta: float) -> void:
	position.x -= scroll_speed * delta


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	var clone = self.duplicate()
	clone.position.x += WIDTH
	add_sibling(clone)


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
