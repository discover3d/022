extends Node

var Players : Dictionary = {}

func add_player(name: String, id: int) -> void:
	if !Players.has(id):
		Players[id] = Player.new(name, id)
