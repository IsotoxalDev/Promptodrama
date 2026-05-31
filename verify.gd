extends Control

func _ready() -> void:
	$%Prompt.text = Global.prompt

func _on_verify_pressed() -> void:
	$PasswordPopup.popup_centered()

func _on_button_pressed() -> void:
	if $"%Password".text == Global.password:
		get_tree().change_scene_to_file("res://Player/loading.tscn")
	else: $"%ERROR".text = "WRONG PASSWORD"
