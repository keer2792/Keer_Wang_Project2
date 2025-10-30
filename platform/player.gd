extends CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += 900*delta
	
	velocity.x = 0
	if Input.is_action_pressed("A"):
		velocity.x = -100
	
	if Input.is_action_pressed("D"):
		velocity.x = 100
		
	if Input.is_action_just_pressed("W"):
		$jump.play()
		velocity.y = -300
	
	if velocity.x < 0:
		$AnimatedSprite2D.scale.x = -1
	elif velocity.x > 0:
		$AnimatedSprite2D.scale.x = 1
	
	if velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	else:
		$AnimatedSprite2D.play("run")
	
	move_and_slide()
