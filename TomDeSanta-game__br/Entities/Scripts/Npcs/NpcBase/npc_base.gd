extends CharacterBody2D

@export var speed: float = 300.0

enum Direction { UP, DOWN, LEFT, RIGHT }

var current_direction: Direction = Direction.DOWN

func _ready() -> void:
	current_direction = Direction.DOWN

func _physics_process(_delta: float) -> void:
	move(current_direction)

	move_and_slide()

func move(direction: Direction) -> void:
	velocity = Vector2.ZERO

	current_direction = direction
 
	match direction:
		Direction.UP:
			velocity.y = -speed
		Direction.DOWN:
			velocity.y = speed
		Direction.LEFT:
			velocity.x = -speed
		Direction.RIGHT:
			velocity.x = speed

func set_direction(new_direction: Direction) -> void:
	current_direction = new_direction
