extends Node2D

@export var id: int
var game_overed: bool = false

@onready var _player: Player = $Player
@onready var _base_layer: TileMapLayer = $BaseLayer

func _ready() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/overworld.ogg"))
	Data.hp_set.connect(_on_hp_set)
	_player.get_camera().limit_right = _base_layer.get_used_rect().end.x * 16


func _on_level_clear() -> void:
	Data.level += 1
	_player.state = Player.State.AUTO_MOVING
	MusicManager.play_music(preload("res://assets/audio/music/wewishyouamerrycrisis.ogg"))
	await MusicManager.finished
	if Data.level < 5:
		get_tree().change_scene_to_file("res://src/ui/shop.tscn")
	else:
		get_tree().change_scene_to_file("res://src/ui/end_screen.tscn")


func _on_hp_set(new_hp: int) -> void:
	if new_hp <= 0:
		game_over()


func game_over() -> void:
	if game_overed:
		return
	game_overed = true
	MusicManager.play_music(preload("res://assets/audio/music/ded.ogg"))
	await MusicManager.finished
	get_tree().change_scene_to_file("res://src/ui/game_over.tscn")
