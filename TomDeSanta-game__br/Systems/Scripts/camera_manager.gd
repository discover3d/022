extends Node

# Zone 1
@export var main_camera: PhantomCamera2D
@export var zoom_camera: PhantomCamera2D

# Zone 2
@export var main_camera_2: PhantomCamera2D
@export var zoom_camera_2: PhantomCamera2D

# Zone 3
@export var main_camera_3: PhantomCamera2D
@export var zoom_camera_3: PhantomCamera2D

@onready var timer: Timer = Timer.new()
@onready var timer_3: Timer = Timer.new()

func _ready():
	if main_camera and zoom_camera:
		add_child(timer)
		timer.wait_time = 2.0
		timer.one_shot = true
		timer.timeout.connect(_on_timer_timeout)
		timer.start()

		main_camera.priority = 1
		zoom_camera.priority = 0
	if main_camera_2 and zoom_camera_2:
		main_camera_2.priority = 1
		zoom_camera_2.priority = 0
	if main_camera_3 and zoom_camera_3:
		main_camera_3.priority = 1
		zoom_camera_3.priority = 0
		await get_tree().create_timer(2.0).timeout
		main_camera_3.priority = 0
		zoom_camera_3.priority = 1
		
func zoom_in():
	main_camera.priority = 0
	zoom_camera.priority = 1
	
func zoom_out():
	main_camera.priority = 1
	zoom_camera.priority = 0

func _on_timer_timeout() -> void:
	zoom_in()
