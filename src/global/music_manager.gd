extends AudioStreamPlayer


func play_music(audio: AudioStream) -> void:
	if stream == audio:
		return
	stream = audio
	play()
	await finished
	stream = null
