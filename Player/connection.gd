extends Control

func _on_connect_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_client($"%ServerIP".text, 4444)
	multiplayer.multiplayer_peer = peer
	if error:
		print(error)
	get_tree().change_scene_to_file("res://Player/gameStart.tscn")
