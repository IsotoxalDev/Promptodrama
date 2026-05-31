extends Control

func _ready() -> void:
	pass


func _player() -> void:
	get_tree().change_scene_to_file("res://Player/connection.tscn")


func _server() -> void:
	get_tree().change_scene_to_file("res://Server/Server.tscn")
