extends Node

var initialized = false

var channel_name = ""
var oauth_token = ""
var chroma_key = false

var serializable_fields = [
	"channel_name",
	"oauth_token",
	"chroma_key"
]

const SETTINGS_SAVE_FILE_PATH = "user://settings.save"
const MAIN_MENU_SCENE = "res://scenes/main_menu.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func initialize() -> void:
	if initialized:
		return
	load_saved_settings()
	initialized = true

func load_saved_settings() -> void:
	if not FileAccess.file_exists(SETTINGS_SAVE_FILE_PATH):
		return
	var save_file = FileAccess.open(SETTINGS_SAVE_FILE_PATH, FileAccess.READ)
	if save_file:
		var test_json_conv = JSON.new()
		test_json_conv.parse(save_file.get_as_text())
		var saved_data = test_json_conv.get_data()
		for field in saved_data:
			set(field, saved_data[field])
		save_file.close()

func save_settings() -> void:
	var save_file = FileAccess.open(SETTINGS_SAVE_FILE_PATH, FileAccess.WRITE)
	if save_file:
		var save_data = {}
		for field in serializable_fields:
			save_data[field] = get(field)
		save_file.store_line(JSON.stringify(save_data))
		save_file.close()
