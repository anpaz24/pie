extends Area2D
class_name Bullet


@export var SPEED = 350
@export var HOMING = 0

var direction = Vector2.ZERO
var target = null


func start(_origin, _target):
	SPEED = SPEED * randf_range(0.75, 1.5)
	
	global_transform.origin = _origin
	target = _target
	
	seek()


func seek():
	if target:
		direction = (target.position - position).normalized()
		rotation = direction.angle()


func _physics_process(delta):
	position += direction * SPEED * delta


# Stuff shared by all bullets
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.damage()
	queue_free()
