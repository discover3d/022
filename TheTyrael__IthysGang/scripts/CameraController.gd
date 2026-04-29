extends Camera2D

@export var maxZoomOut : Vector2 = Vector2(1.0,1.0)
@export var maxZoomIn : Vector2 = Vector2(3.0,3.0)
var viewportSize : Vector2 = Vector2(1920,1080)
var mapSize : Vector2 = Vector2(2432,896)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if event.button_mask == MOUSE_BUTTON_MASK_MIDDLE:
			position -= event.relative * 1/zoom.x
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if zoom > maxZoomOut:
				zoom -= Vector2(0.25,0.25)
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			if zoom < maxZoomIn:
				zoom += Vector2(0.25,0.25)
