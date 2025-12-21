extends ColorRect

var _active: bool = false

@onready var _animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	call_deferred("play_music")


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.is_action("jump"):
			if _active:
				get_tree().change_scene_to_file("res://src/ui/title_screen.tscn")
			else:
				_animation_player.play("RESET")
				_active = true


func play_music() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/death.ogg"))
	await MusicManager.finished
	_active = true
