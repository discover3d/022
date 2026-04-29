extends State
class_name PlayerIdle

@export var player: CharacterBody2D
@export var sprite : AnimatedSprite2D
@export var slow_down_speed := 50.0

var direction : int
var idle_time : float

func randomize_idle() -> void:
	sprite.play("idle")
	direction = 0
	idle_time = randf_range(1,3)

func Update(delta : float) -> void:
	if idle_time > 0:
		idle_time -= delta
	else:
		randomize_idle()

func Physics_Update(delta : float) -> void:
	if player:
		player.velocity.x = move_toward(player.velocity.x, 0, slow_down_speed)
