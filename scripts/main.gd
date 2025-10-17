extends Node2D

@export var mob_scene: PackedScene
@export var point_scene : PackedScene
@export var powerup_scene : PackedScene

var score
var game_running

func _ready():
	$MenuMusic.play()
	pass

# Functions
func game_over():
	game_running = false
	$ScoreTimer.stop()
	$MobTimer.stop()
	
	$HUD.show_game_over()
	get_tree().call_group("points", "queue_free")
	
	$Music.stop()
	$DeathSound.play()
	await get_tree().create_timer(2.5).timeout
	
	$MenuMusic.play()
	
func new_game():
	score = 0
	game_running = true
	
	$Player.start($StartPosition.position)
	$Player.shield = 0
	
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
		
	get_tree().call_group("mobs", "queue_free")
	get_tree().call_group("points", "queue_free")
	
	$MenuMusic.stop()	
	$Music.play()
	
	create_timer_point()

func create_timer_point():
	var point_timeout = randi_range(10, 20)
	await get_tree().create_timer(point_timeout).timeout
	
	var point = point_scene.instantiate()
	var cord = Vector2(randi_range(10, 460), randi_range(10, 700))
	
	point.position = Vector2(cord)
	
	point.point_collected.connect(_on_point_collected)
	point.point_expired.connect(_on_point_expired)
	
	add_child(point)
	pass

func score_up(value):
	score += value
	
	if score >= 100:
		print("New tail")
	$HUD.update_score(score)

# Events
func _on_point_expired():
	create_timer_point()

func _on_point_collected(point) -> void:
	score_up(point)

func _on_score_timer_timeout():
	score_up(1)
	
func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

func _on_mob_timer_timeout():
	# Create a new instance of the Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	mob.z_index = 2
	
	# Spawn the mob by adding it to the Main scene.
	add_child(mob)
