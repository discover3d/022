extends State
class_name PlayerWander

@export var player: CharacterBody2D
@export var sprite : AnimatedSprite2D
@export var move_speed := 50.0

var direction : int
var wander_time : float 

func randomize_wander() -> void:
	direction = randi_range(-1, 1)
	wander_time = randf_range(1,3)
	if direction == 0:
		sprite.play("idle")
		return
	if direction > 0:
		sprite.flip_h = true
	elif direction < 0:
		sprite.flip_h = false
	sprite.play("walk")

func Enter() -> void:
	randomize_wander()

func Exit() -> void:
	pass

func Update(delta: float) -> void:
	if wander_time > 0:
		wander_time -= delta
	else:
		randomize_wander()

func Physics_Update(delta: float) -> void:
	if player:
		player.velocity.x = direction * move_speed
	pass
