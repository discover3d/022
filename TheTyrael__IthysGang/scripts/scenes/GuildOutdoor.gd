extends SceneManager

@export var PlayerScene : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if SettingsManager.chroma_key:
		%Background.hide()
	else:
		%Background.show()
	add_player_to_scene()
	var chat = $Twitch
	chat.join_command.connect(add_player_to_scene)

func get_player_scene() -> PackedScene:
	return PlayerScene
