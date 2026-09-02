class_name Splatter extends RigidBody2D


@onready var anim_tree = $AnimationTree


func start(origin) -> void:
	position = origin


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.damage()
		queue_free()
	anim_tree.get("parameters/playback").travel("FloorDefault")


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		body.speed_debuff()
		anim_tree.get("parameters/playback").travel("FloorActive")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		body.speed_dedebuff()
		anim_tree.get("parameters/playback").travel("FloorDefault")
