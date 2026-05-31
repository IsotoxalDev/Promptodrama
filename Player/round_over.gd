extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var point = Global.rem_time as float /Global.total_time as float *10
	var point_formatted = "%.2f" % point
	$VBoxContainer/VBoxContainer/Points.text = point_formatted
	var fields = {"key": "isthisrealwaytomakealegitrequest", "team_id": Global.team_id, "points": int(point_formatted)}
	var headers = ["Content-Type: application/json"]
	$HTTPRequest.request("http://"+Global.server_ip+":5000/prompt/update_point", headers, HTTPClient.METHOD_POST, JSON.stringify(fields))


func _on_next_round_pressed() -> void:
	get_tree().change_scene_to_file("res://Player/gameStart.tscn")
