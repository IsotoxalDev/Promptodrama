extends Control

func _on_timer_timeout() -> void:
	$Countdown.set_text(str(int($Countdown.get_text())-1))

func _ready() -> void:
	$Countdown.text = str(Global.rem_time)

func _on_button_pressed() -> void:
	Global.rem_time = int($Countdown.text)
	Global.prompt = $"%Prompt".text
	get_tree().change_scene_to_file("res://Player/loading.tscn")
