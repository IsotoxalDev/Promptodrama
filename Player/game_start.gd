extends Control

var data = {}

func _ready() -> void:
	var headers = ["Content-Type: application/json"]
	var fields
	$HTTPRequest.request("http://"+Global.server_ip+":5000/prompt/get_group_data", headers, HTTPClient.METHOD_GET)
	pass

func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	data = JSON.parse_string(body.get_string_from_utf8())
	print(data)
	for i in data:
		$"%GroupData".add_item(i["group_name"])
	
	for i in data[0]["teams"]:
		$"%TeamData".add_item(i["team_name"])

func _on_group_data_item_selected(index: int) -> void:
	$"%TeamData".clear()
	for i in data[index]["teams"]:
		$"%TeamData".add_item(i["team_name"])


func _on_start_round_pressed() -> void:
	#Global.team_id = data[$"%GroupData".selected]["teams"][$"%TeamData".selected]["team_id"]
	Global.rem_time = Global.total_time
	get_tree().change_scene_to_file("res://Player/prompter.tscn")
