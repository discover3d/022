extends Node2D
class_name SceneManager

var player_in_scene = {}

# Function to add players to the scene (common functionality)
func add_player_to_scene() -> void:
	for i in GameManager.Players:
		if !player_in_scene.has(GameManager.Players[i].id):
			var current_player = get_player_scene().instantiate()
			var spawn = $PlayerSpawn
			current_player.set_player_name(GameManager.Players[i].name)
			add_child(current_player)
			current_player.global_position = spawn.global_position
			player_in_scene[GameManager.Players[i].id] = GameManager.Players[i]

# Virtual function to be overridden by child classes
func get_player_scene() -> PackedScene:
	return null
