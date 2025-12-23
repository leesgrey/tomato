extends Button

@export var room_scene: PackedScene
@export var idk: LineEdit

var PORT = 51279


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _button_pressed():
	var peer = ENetMultiplayerPeer.new()
	var res: Error = peer.create_client(idk.text, PORT)
	if res == Error.OK:
		multiplayer.multiplayer_peer = peer
		get_tree().change_scene_to_packed(room_scene)
	else:
		print(res)
