extends Node


"""
Attack unlocks every 10 seconds??? + speed up
Basic projectile (ember)
Platforms + Area attack (rolling pin)
Straight projectile (fork, dish???)
Splatter
Homing projectile???
"""
const Splatter = preload("res://scenes/splatter.tscn")
const Fork = preload("res://scenes/fork.tscn")
const Platform = preload("res://scenes/platform.tscn")
const RollingPin = preload("res://scenes/rolling_pin.tscn")
const Ember = preload("res://scenes/ember.tscn")
const Mitten = preload("res://scenes/mitten.tscn")

var difficulty_countdown_max = 10
var difficulty_countdown = difficulty_countdown_max # Seconds until difficulty up
var difficulty = 0

@onready var bullet_timer = $BulletTimer
@onready var top_path = $TopPath/PathFollow2D
@onready var platform_path = $PlatformPath/PathFollow2D
@onready var border_path = $BorderPath/PathFollow2D
@onready var right_path = $RightPath/PathFollow2D
@onready var floor_marker = $FloorMarker


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bullet_timer.start()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_bullet_timer_timeout() -> void:
	# Heightens difficulty level every so often
	difficulty_countdown-=1
	if difficulty_countdown == 0:
		difficulty_countdown = difficulty_countdown_max
		difficulty+=1
		if difficulty == 2 or difficulty == 5:
			var mitten = Mitten.instantiate()
			mitten.start(_get_spawn(border_path), $"../Player")
			add_child(mitten)
	# Spawns bullets depending of difficulty
	# Im in a rush okay???
	if difficulty >= 0 and chance():
		var splatter = Splatter.instantiate()
		splatter.start(_get_spawn(top_path))
		add_child(splatter)
	
	if difficulty >= 0 and chance():
		var fork = Fork.instantiate()
		fork.start(_get_spawn(border_path), $"../Player")
		add_child(fork)

	if difficulty >=1 and small_chance():
		var platform = Platform.instantiate()
		platform.start(_get_spawn(platform_path))
		add_child(platform)
	
	if difficulty >= 3 and small_chance():
		var rolling_pin = RollingPin.instantiate()
		rolling_pin.start($FloorMarker.position)
		add_child(rolling_pin)
		
	if difficulty >= 2 and small_chance():
		var ember = Ember.instantiate()
		ember.start(_get_spawn($RightPath/PathFollow2D))
		add_child(ember)

# Returns random spawn position in path
func _get_spawn(path) -> Vector2:
	path.progress_ratio = randf()
	return path.position
	
# To add a bit of randomness to generation
func small_chance() -> bool:
	return randf() < 0.5

func chance() -> bool:
	return randf() < 0.75
	
