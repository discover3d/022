extends Node

const SERVER_IP = "127.0.0.1"
const SERVER_PORT = 8080

func become_host() -> void:
	print("Starting Host")
	
	var server_peer = ENetMultiplayerPeer.new()
	server_peer.create_server(SERVER_PORT)
	
	multiplayer.multiplayer_peer = server_peer
	multiplayer.peer_connected.connect(_player_connected)
	multiplayer.peer_disconnected.connect(_player_disconnected)
	

func become_player() -> void:
	print("Player joining")
	
	var client_peer = ENetMultiplayerPeer.new()
	client_peer.create_client(SERVER_IP, SERVER_PORT)
	
	multiplayer.multiplayer_peer = client_peer
	

func _player_connected(id: int) -> void:
	print("player connected to server: %s" % id)

func _player_disconnected(id: int) -> void:
	print("player disconnected from server: %s" % id)
