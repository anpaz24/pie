extends Area2D


var speed = 50
var steer_force = 1000


var velocity = Vector2.ZERO
var acceleration = Vector2.ZERO
var target = null


func start(_origin, _target):
	global_transform.origin = _origin
	target = _target


func seek():
	var steer = Vector2.ZERO
	if target:
		var desired = (target.position - position).normalized() * speed
		steer = (desired - velocity).normalized()
	return steer


func _physics_process(delta):
	acceleration += seek()
	velocity += acceleration * delta
	rotation = velocity.angle()
	position += velocity * delta


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.damage()
