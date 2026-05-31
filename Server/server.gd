extends Control

var free = []
var work = {}

var fields = {
	"model": "black-forest-labs/FLUX.1-schnell",
	"width": 1024,
	"height": 768,
	"steps": 4,
	"n": 1,
	"response_format": "b64_json"
}

func _log(txt):
	var lb = Label.new()
	lb.text = str(txt)
	$"%LOG".add_child(lb)
	lb.grab_focus()

func _ready() -> void:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(4444, 32)
	_log("Server Started")
	peer.peer_connected.connect(func (ip): _log("Player connected: "+str(ip)))
	if error:
		print(error)
		return
	multiplayer.multiplayer_peer = peer
	$"%IP".text = IP.get_local_addresses()[0]
	NetworkHandler.new_prompt.connect(func(prompt, id): _log(prompt))
	#queue = [["Chicken Fry"], ["Apple juice"], ["cauliflower curry"]]

func _process(delta: float) -> void:
	if Global.queue:
		if free:
			var headers = ["Content-Type: application/json", "Authorization: Bearer 85b80fc334092a5a0c2b3b9d06defea389c4b3943b07348a8f2c3c9d5b232f07"]
			fields.prompt = "["+Global.queue[0][0]+"]"
			_log(fields.prompt)
			var json = JSON.stringify(fields)
			var htt: HTTPRequest = HTTPRequest.new()
			self.add_child(htt)
			htt.connect("request_completed", _on_http_request_request_completed.bind(free[0]))
			htt.connect("request_completed", htt.queue_free)
			var response = htt.request("https://api.together.xyz/v1/images/generations", headers, HTTPClient.METHOD_POST, json)
			work[free[0]] = Global.queue[0][1]
			free.pop_front()
			Global.queue.pop_front()

func _add_ip_slot() -> void:
	var ln: PackedScene = load("res://ip_set.tscn")
	var l = ln.instantiate()
	$"%IPBox".add_child(l)

func _on_update_pressed() -> void:
	free = []
	for ips in $"%IPBox".get_children():
		var t = ips.get_children()[0].text
		if t not in work:
			free.append(t)
	_log("Device Updated")

func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray, ip: String):
	free.append(ip)
	NetworkHandler.return_data(body.get_string_from_utf8(), work[ip])
	_log("Done")
	_log(JSON.parse_string(body.get_string_from_utf8())["object"])
