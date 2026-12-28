extends CharacterBody2D
class_name player

@export var speed = 300.0
@export var friction = 10.0
@export var acceleration = 20.0

func _ready() -> void:
	print("player has entered the scene")

func _input(_event: InputEvent):
	pass
	
func _physics_process(_delta: float) -> void:
	var direction = Vector2.ZERO
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction != Vector2.ZERO:
		velocity.y = move_toward(velocity.y, (speed * direction.y), acceleration)
		velocity.x = move_toward(velocity.x, (speed * direction.x), acceleration)
	else:
		velocity.x = move_toward(velocity.x, 0, friction)
		velocity.y = move_toward(velocity.y, 0, friction)
	move_and_slide()
