extends Node

signal new_prompt(prompt, id)

@rpc("any_peer")
func add_prompt(prompt, id):
	Global.queue.append([prompt, id])
	new_prompt.emit()

@rpc("authority")
func set_data(data):
	Global.response = JSON.parse_string(data)
	get_tree().change_scene_to_file("res://Player/guesser.tscn")
@rpc("authority")
func set_ip(ip):
	Global.server_ip = ip;

func ip(ip):
	
	for i in multiplayer.get_peers():
		rpc_id(i, "set_ip", ip)


func return_data(data, id):
	rpc_id(id, "set_data", data)

func send_prompt():
	rpc_id(1, "add_prompt", Global.prompt, multiplayer.multiplayer_peer.get_unique_id())
