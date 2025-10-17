extends Control

@export var pupil_radius: float = 0
@export var speed: float = 5.0 

var pupil_center := Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pupil_center = $White/Pupil.position
	$Mascot.play()
	
	pupil_radius = $White/Shape.shape.radius
	
	pass # Replace with function body.
	
func _process(delta):
	var mouse_pos = get_global_mouse_position()
	var dir = mouse_pos - (global_position + pupil_center)  # vetor do olho até o mouse
	var target_pos = Vector2.ZERO
	
	if dir.length() <= pupil_radius:
		target_pos = pupil_center
	else:
		dir = dir.normalized() * pupil_radius
		target_pos = pupil_center + dir

	# movimento suave
	$White/Pupil.position = $White/Pupil.position.lerp(target_pos, speed * delta)
