extends Area2D

signal point_collected
signal point_expired

@export var points : int
@export var point_duration : int = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	points = randi_range(5, 15) 
	
	point_timer()
	pass # Replace with function body.

func point_timer():
	await get_tree().create_timer(point_duration).timeout
	
	queue_free()
	point_expired.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_entered(area: Area2D) -> void:
	
	if not area.is_in_group('player'):
		return
	
	point_collected.emit(points)
	$Sprite2D.hide()
	$CollisionShape2D.set_deferred("disabled", true)
	
	var label  = Label.new()
	label.text = '+{0} pontos'.format([str(points)])
	
	label.z_index = 10
	add_child(label)
	
	var tween = get_tree().create_tween()
	tween.tween_property(label, "position:y", label.position.y - 50, 1.0)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 1.0)
	
	tween.finished.connect(func():
		label.queue_free()
	)
