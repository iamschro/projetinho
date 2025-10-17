extends Node2D

signal powerup_end
signal powerup_collected
signal powerup_expired

@export var powerup_name : String = 'shield'
@export var sprite_index : int
@export var power_up_duration : int = 10

var powerup_list = ['shield', 'speed', 'size']

func _ready() -> void:
	$Label.text = powerup_name

func update_speed(player, duration, speed_increase):
	
	hide()
	$CollisionShape2D.set_deferred("disabled", true)
	
	player.speed += speed_increase
	await get_tree().create_timer(duration).timeout
	player.speed -= speed_increase
	
	powerup_end.emit()
	queue_free()
	

func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player"):
		return 
	
	match self.powerup_name:
		"shield":
			area.shield += 1
		"speed":
			self.update_speed(area, 5, 200)
			return
	
	queue_free()
	powerup_end.emit()
	
