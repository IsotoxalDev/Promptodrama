extends Control

var guess_time

func _on_timer_timeout() -> void:
	$%Countdown.set_text(str(int($%Countdown.get_text())-1))

func _ready() -> void:
	$"%Countdown".text = str(Global.rem_time)
	if Global.response:
		var image = Image.new()
		if !Global.response:return
		# Get the base64-encoded image data from the response
		var base64_data = Global.response["data"][0]['b64_json']
		# Decode the base64 string into raw binary data
		var decoded_data = _base64_decode(base64_data)
		$"%ERROR".text = Marshalls.base64_to_utf8(base64_data)
		var error = image.load_png_from_buffer(decoded_data)
		push_error("Couldn't load the image.")
		var texture = ImageTexture.create_from_image(image)
		$"%gen".texture = texture

func _base64_decode(base64_string: String) -> PackedByteArray:
	return PackedByteArray(Marshalls.base64_to_raw(base64_string))


func _on_next_prompt_pressed() -> void:
	get_tree().change_scene_to_file("res://Player/prompter.tscn")
	Global.rem_time = int($"%Countdown".text)

func _on_guess_complete_pressed() -> void:
	$PasswordPopup.popup_centered()
	$"%STOPTIME".text = $"%Countdown".text
	guess_time = int($"%Countdown".text)

func _on_button_pressed() -> void:
	if $"%Password".text == Global.password:
		Global.rem_time = guess_time
		get_tree().change_scene_to_file("res://Player/round_over.tscn")
	else: $"%ERROR".text = "WRONG PASSWORD"
