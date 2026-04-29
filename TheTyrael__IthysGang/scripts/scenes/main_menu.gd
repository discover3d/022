extends Control

var player_id = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SettingsManager.initialize()
	
	switch_to_main()
	pass # Replace with function body.


func hide_all() -> void:
	for child in get_children():
		child.hide()


func switch_to_main():
	hide_all()
	$Main.show()

func check_required_set() -> bool:
	if SettingsManager.channel_name == "":
		$Main/ErrorMessage.text = "ERROR: PLEASE FILL IN THE CHANNEL NAME"
		$Main/ErrorMessage.show()
		return false
	$Main/ErrorMessage.hide()
	return true

func _on_open_scene_1_button_up() -> void:
	if !check_required_set():
		return
	get_tree().change_scene_to_file("res://scenes/guild_outdoor.tscn")
	pass # Replace with function body.


func _on_open_scene_2_button_up() -> void:
	if !check_required_set():
		return
	get_tree().change_scene_to_file("res://scenes/guild_indoor.tscn")
	pass # Replace with function body.


func _on_settings_button_up() -> void:
	$Settings/GridContainer/channel_name.text = SettingsManager.channel_name
	$Settings/GridContainer/background_chroma.button_pressed = SettingsManager.chroma_key
	hide_all()
	$Settings.show()
	pass # Replace with function body.


func _on_exit_button_up() -> void:
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
	get_tree().quit()
	pass # Replace with function body.


func _on_back_button_up() -> void:
	switch_to_main()
	pass # Replace with function body.


func _on_credits_button_up() -> void:
	hide_all()
	$Credits.show()
	pass # Replace with function body.

func become_host() -> void:
	print("Becoming Host")
	MultiplayerManager.become_host()

func become_player() -> void:
	print("Becoming Player")
	MultiplayerManager.become_player()


func _on_save_button_up() -> void:
	SettingsManager.channel_name = $Settings/GridContainer/channel_name.text
	SettingsManager.chroma_key = $Settings/GridContainer/background_chroma.button_pressed
	SettingsManager.save_settings()
	check_required_set()
	switch_to_main()
	pass # Replace with function body.


func _on_background_chroma_toggled(toggled_on: bool) -> void:
	if toggled_on:
		RenderingServer.set_default_clear_color(Color.hex(0x00b140ff))
		$Settings/GridContainer/background_chroma.text = "ON"
	else:
		RenderingServer.set_default_clear_color(Color.hex(0x4d4d4dff))
		$Settings/GridContainer/background_chroma.text = "OFF"
	pass # Replace with function body.
