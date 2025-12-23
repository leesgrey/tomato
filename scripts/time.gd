@warning_ignore("integer_division") extends Resource
class_name TimerData

var total: int
var remaining: int


func _init(s: int) -> void:
	total = s


func get_string(force_show_hours := false) -> String:
	var hours = remaining / 3600
	var rem = remaining % 3600
	var minutes = rem / 60
	var seconds = rem % 60
	var time_string = ""

	if hours != 0 or force_show_hours:
		if hours < 10:
			time_string += "0"
		time_string += str(hours) + ":"
	if minutes < 10:
		time_string += "0"
	time_string += str(minutes) + ":"
	if seconds < 10:
		time_string += "0"
	time_string += str(seconds)

	return time_string


func decrement_time(step: int = 1):
	remaining -= step


func set_total(new_total: int):
	total = new_total
	remaining = new_total
