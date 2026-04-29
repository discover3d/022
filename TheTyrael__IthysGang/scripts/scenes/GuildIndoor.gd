extends SceneManager

@export var PlayerScene : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_player_to_scene()
	var chat = $Twitch
	chat.join_command.connect(add_player_to_indoor_scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_player_scene() -> PackedScene:
	return PlayerScene
	
func add_player_to_indoor_scene() -> void:
	$"Small Guild Hall/Walls".set_cell(Vector2i(11,19), 0, Vector2i(4,16))
	$"Small Guild Hall/Walls".set_cell(Vector2i(11,20), 0, Vector2i(4,17))
	add_player_to_scene()
	await get_tree().create_timer(1).timeout
	$"Small Guild Hall/Walls".set_cell(Vector2i(11,19), 0, Vector2i(3,16))
	$"Small Guild Hall/Walls".set_cell(Vector2i(11,20), 0, Vector2i(3,17))
