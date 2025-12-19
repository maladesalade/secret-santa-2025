extends ColorRect


func _ready() -> void:
	call_deferred("play_music")


func play_music() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/death.ogg"))
	await MusicManager.finished
