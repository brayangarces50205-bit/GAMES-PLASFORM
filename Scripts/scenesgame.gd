extends Node2D


func _ready() -> void:
	var music_stream := $Music.stream.duplicate() as AudioStreamMP3
	music_stream.loop = true
	$Music.stream = music_stream
	$Player.lives_changed.connect(_on_lives_changed)
	_on_lives_changed($Player.lives)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("IZQUIERDA") or event.is_action_pressed("DERECHA") or event.is_action_pressed("SALTAR") or event.is_action_pressed("ATACAR"):
		$Music.play()
		set_process_input(false)


func _on_lives_changed(remaining: int) -> void:
	$HUD/Lives.text = "Vidas: %d" % remaining
	if remaining == 0:
		$HUD/Lives.text = "Sin vidas"
		$Music.stop()
		await get_tree().create_timer(1.1).timeout
		get_tree().reload_current_scene()
