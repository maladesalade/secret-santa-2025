extends ColorRect


func _ready() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/becausemynameistetopear.ogg"))
	await MusicManager.finished
	get_tree().quit()
