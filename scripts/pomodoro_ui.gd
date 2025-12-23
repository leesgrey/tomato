extends CanvasLayer

@export var pomodoro_button: Button
@export var short_break_button: Button
@export var long_break_button: Button
@export var start_pause_ready_button: Button

@export var timer_label: RichTextLabel
@export var decrement_timer: Timer
@export var time_left: int

var paused: bool = true


func _ready() -> void:
	pomodoro_button.pressed.connect(_on_pomodoro_button_pressed)
	short_break_button.pressed.connect(_on_short_break_button_pressed)
	long_break_button.pressed.connect(_on_long_break_button_pressed)
	start_pause_ready_button.pressed.connect(_on_start_pause_ready_button_pressed)


	if multiplayer.is_server():
		_set_timer_to.bind(1500).rpc()
		multiplayer.peer_connected.connect(_on_peer_connected)
		decrement_timer.timeout.connect(_decrement_time)
	else:
		pass


func _on_pomodoro_button_pressed():
	_set_timer_to.bind(3).rpc()
	#_set_timer_to.bind(1500).rpc()


func _on_short_break_button_pressed():
	_set_timer_to.bind(300).rpc()


func _on_long_break_button_pressed():
	_set_timer_to.bind(900).rpc()


func _on_start_pause_ready_button_pressed():
	if paused:
		_start_timer()
	else:
		_pause_timer()


func _update_timer():
	timer_label.text = get_string_from_seconds(time_left)


@rpc("call_local", "reliable")
func _set_timer_to(seconds: int):
	time_left = seconds
	_update_timer()


# server only
func _start_timer(update_delay: float = 0):
	paused = false
	await get_tree().create_timer(update_delay).timeout
	decrement_timer.start()


# server only
func _pause_timer():
	paused = true
	decrement_timer.stop()
	print("paused: ", paused)


# server only
func _decrement_time():
	time_left -= 1
	_update_timer()
	sync_timer.rpc(time_left, 0, false)

	if time_left == 0:
		decrement_timer.stop()
		paused = true
		timeout.rpc()


func _on_peer_connected(peer_id: int):
	sync_timer.bind(time_left, decrement_timer.time_left, paused).rpc_id(peer_id)


@rpc("reliable")
func sync_timer(new_time_left: int, update_time_left: float, is_paused: bool):
	time_left = new_time_left
	paused = is_paused
	if !paused:
		_start_timer(update_time_left)
		_update_timer()
	else:
		_update_timer()

@rpc("call_local", "reliable")
func timeout():
	print(multiplayer.get_unique_id(), ": timer finished")


func get_string_from_seconds(seconds: int, force_show_hours := false) -> String:
	var h = seconds / 3600
	var rem = seconds % 3600
	var m = rem / 60
	var s = rem % 60
	var time_string = ""

	if h != 0 or force_show_hours:
		if h < 10:
			time_string += "0"
		time_string += str(h) + ":"
	if m < 10:
		time_string += "0"
	time_string += str(m) + ":"
	if s < 10:
		time_string += "0"
	time_string += str(s)

	return time_string
