extends Button

@export var room_scene: PackedScene


func _ready() -> void:
	pressed.connect(_button_pressed)


func _process(_delta: float) -> void:
	pass


func _button_pressed():
	get_tree().change_scene_to_packed(room_scene)
