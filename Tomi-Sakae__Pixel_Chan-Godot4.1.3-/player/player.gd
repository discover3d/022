extends Area2D
signal hit

@export var toc_do = 400
var man_hinh 

func _ready():
	man_hinh = get_viewport_rect().size
	
func _process(delta):
	var phuong_huong = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		phuong_huong.x += 1
	if Input.is_action_pressed("ui_left"):
		phuong_huong.x -= 1
	if Input.is_action_pressed("ui_down"):
		phuong_huong.y += 1
	if Input.is_action_pressed("ui_up"):
		phuong_huong.y -= 1
		
	if phuong_huong.length() > 0:
		phuong_huong = phuong_huong.normalized() * toc_do
		
	position += phuong_huong * delta
	position = position.clamp(Vector2.ZERO, man_hinh)
	
	


func _on_body_entered(body):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)
	pass # Replace with function body.

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	

