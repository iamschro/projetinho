extends Node2D

@export var point_scene : PackedScene
@export var power_up_scene : PackedScene


var spaw_position = Vector2.ZERO
var score = 0
var score_multiplier = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spaw_position = $Player.position
	self.update_label()
	$Player.show()
	
	$PowerUp2.powerup_end.connect(_on_powerup_end)
	
	$ScoreTimer.start()
	
	create_timer_point()
	create_timer_powerup()

func create_timer_powerup():
	var upgrade_time = randf_range(3, 10)
	
	print("upgrade em " + str(upgrade_time))
	
	await get_tree().create_timer(upgrade_time).timeout
	
	var spawn = randf()
	var spawn_chance = 1

	if spawn <= spawn_chance:
		spawn_powerup()
		return
	
	print("Let's go gambling ...")
	create_timer_powerup()
	pass

func spawn_powerup():
	var power_up_options = [[0, 'shield'], [1, 'speed']]
	var cord = Vector2(randi_range(10, 460), randi_range(10, 700))
	var power_up_selected = power_up_options.pick_random()
	
	var power_up_node = power_up_scene.instantiate()

	power_up_node.position     = cord
	power_up_node.sprite_index = power_up_selected[0]
	power_up_node.powerup_name = power_up_selected[1]
	
	power_up_node.powerup_end.connect(_on_powerup_end)
	
	add_child(power_up_node)
	
	create_timer_powerup()
	pass
 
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

func update_label():
	$HUD/Counts/Shield.text = 'Shield: {0}'.format([str($Player.shield)])
	
	$HUD/Counts/Speed.text = "Speed: {0}".format([str($Player.speed)])
	
	$HUD/Counts/Points.text = "Points: {0}".format([str(score)])

func score_updade(points):
	score += ceil(points * score_multiplier)

func _on_point_expired():
	create_timer_point()

func _on_powerup_end():
	self.update_label()

func _on_player_hit() -> void:
	self.update_label()
	pass # Replace with function body.

func _on_player_critical_hit() -> void:
	$Player.position = spaw_position
	$Player/CollisionShape2D.set_deferred("disabled", false)
	
	$Player.show()
	pass # Replace with function body.

func _on_player_area_entered(area: Area2D) -> void:
	self.update_label()
	pass # Replace with function body.

func _on_point_collected(point) -> void:
	score_updade(point)
	update_label()

func _on_score_timeout() -> void:
	score_updade(1)
	update_label()

func _on_score_multiplier_collected(multiplier) -> void:
	
	print(multiplier.multiplier)
	print(multiplier.duration)
	
	score_multiplier = multiplier.multiplier
	await get_tree().create_timer(multiplier.duration).timeout
	score_multiplier = 1
	
	print('End')
	pass # Replace with function body.
