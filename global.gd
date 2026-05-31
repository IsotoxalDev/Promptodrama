extends Node

var response
var rem_time: int = 100
var total_time: int = 100
var prompt: String
const password = "thanima@pod"
var server_ip = ""
var queue = []
var team_id

func _process(delta: float) -> void:
	if rem_time == 0:
		get_tree().change_scene_to_file("res://Player/round_over.tscn")
