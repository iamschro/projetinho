extends Area2D

@export var speed  = 40
@export var shield = 1
@export var size   = 1
@export var proof  = false
@export var tail   = 0

var screen_size

signal hit

signal critical_hit

func _ready() -> void:
	screen_size = get_viewport_rect().size
	
	self.hide()
	#hide()
	pass

func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0
		
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

func blink(duration := 1.0, interval := 0.1):
	var elapsed := 0.0
	
	proof = true
	
	while elapsed < duration:
		$AnimatedSprite2D.visible = false
		await get_tree().create_timer(interval).timeout
		$AnimatedSprite2D.visible = true
		await get_tree().create_timer(interval).timeout
		elapsed += interval * 2
	
	proof = false
	
func _on_body_entered(body):
	self.blink()
	
	if shield >= 1:
		shield -= 1
		hit.emit()
		return
	
	hide()
	$CollisionShape2D.set_deferred("disabled", true)
	critical_hit.emit()
	
