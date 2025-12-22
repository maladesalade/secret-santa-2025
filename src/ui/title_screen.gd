extends TextureRect


func _ready() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/haveyourselfamerrylittlecrisis.ogg"))
	Data.reset()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.is_action("jump"):
			get_tree().change_scene_to_file("res://data/levels/level1.tscn")
