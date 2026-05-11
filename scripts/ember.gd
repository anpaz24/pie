extends Area2D


var speed = Globals.scroll_speed


func start(origin) -> void:
	position = origin
	

func _physics_process(delta):
	position.x -= speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.damage()
	queue_free()
