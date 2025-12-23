extends Node2D

@export var peer_list: VBoxContainer

var is_server: bool
var id: int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if multiplayer.multiplayer_peer is OfflineMultiplayerPeer:
		peer_list.visible = false

	else:
		multiplayer.peer_connected.connect(_peer_connected)
		multiplayer.peer_disconnected.connect(_peer_disconnected)

		is_server = multiplayer.is_server()
		id = multiplayer.get_unique_id()
		_add_peer_to_list(id)
		if is_server:
			pass
		else:
			var peers = multiplayer.get_peers()
			print("peers: ", peers)
			for peer in peers:
				_add_peer_to_list(peer)


func _add_peer_to_list(peer_id: int):
	var peer_text = RichTextLabel.new()
	peer_text.fit_content = true
	peer_text.autowrap_mode = TextServer.AUTOWRAP_OFF
	peer_text.text = str(peer_id)
	peer_list.add_child(peer_text)


func _remove_peer_from_list(peer_id: int) -> bool:
	for peer in peer_list.get_children():
		if peer.text == str(peer_id):
			peer_list.remove_child(peer)
			return true
	return false


func _peer_connected(peer_id: int):
	_add_peer_to_list(peer_id)


func _peer_disconnected(peer_id: int):
	_remove_peer_from_list(peer_id)
