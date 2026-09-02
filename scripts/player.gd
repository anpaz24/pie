class_name Player extends CharacterBody2D


signal hit


var speed = 300 # May be modified f.x. lower when stepping on splatter
var max_speed = 300
const JUMP_VELOCITY = -600.0

var can_jump = true # Works as an on-splatter check
var is_dazed = false # When hit by most projectiles, prevents movement
var is_invulnerable = false

@onready var anim_tree = $AnimationTree
@onready var sprite = $AnimatedSprite2D
@onready var timer = $Timer # After hit timer

# Sfx
@onready var wood_step = $Sounds/WoodStep
@onready var water_step = $Sounds/WaterStep # Pie step, really


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and can_jump:
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.

	var direction := Input.get_axis("move_left", "move_right")
	if direction and not is_dazed and not Input.is_action_pressed("crouch"):
		velocity.x = move_toward(velocity.x, direction * speed, speed/30)
	else:
		velocity.x = move_toward(velocity.x, 0, speed/30)

	# Animation stuff
	if is_dazed:
		anim_tree.get("parameters/playback").travel("Dazed")
	elif not is_on_floor(): # Jumping
		anim_tree.get("parameters/playback").travel("Jump")
	elif Input.is_action_pressed("crouch"): # Crouching
		anim_tree.get("parameters/playback").travel("Crouch")
	elif direction: # Running
		sprite.flip_h = direction < 0.0
		anim_tree.set("parameters/Move/BlendSpace1D/blend_position", (abs(velocity.x)/max_speed))
		anim_tree.get("parameters/playback").travel("Move")
	else: # Idle
		anim_tree.set("parameters/Still/BlendSpace1D/blend_position", int(velocity.x != 0))
		anim_tree.get("parameters/playback").travel("Still")

	move_and_slide()


# Speed debuff etc.
func speed_debuff() -> void:
	velocity.x = velocity.x/2
	speed=max_speed/2
	can_jump=false


func speed_dedebuff() -> void:
	speed=max_speed
	can_jump=true


func damage() -> void:
	if not is_invulnerable:
		Globals.lives -= 1
		speed_debuff()
		is_dazed=true
		is_invulnerable=true
		timer.start()
	


func _on_timer_timeout() -> void: # Dazed timer
	if is_dazed:
		speed_dedebuff()
		is_dazed=false
		timer.start()
		sprite.modulate=Color(1.0, 1.0, 1.0, 0.5)
	else:
		is_invulnerable=false
		sprite.modulate=Color(1.0, 1.0, 1.0, 1.0)


func play_step() -> void:
	if can_jump:
		wood_step.play()
	else:
		water_step.play()
	
