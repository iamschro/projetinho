extends Area2D

signal multiplier_collected

@export var multiplier : float
@export var duration : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	multiplier = (round(randf_range(1.1, 2.0) * 10)) / 10
	duration = randi_range(1, 10)
	


func _on_area_entered(area: Area2D) -> void:
	multiplier_collected.emit(self)
