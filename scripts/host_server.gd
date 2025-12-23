extends Button

var MAX_CLIENTS = 8
var PORT = 51279

@export var room_scene: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _button_pressed():
	var peer = ENetMultiplayerPeer.new()
	var res: Error = peer.create_server(PORT, MAX_CLIENTS)
	if res != Error.OK:
		print(res)

	multiplayer.multiplayer_peer = peer

	get_tree().change_scene_to_packed(room_scene)
