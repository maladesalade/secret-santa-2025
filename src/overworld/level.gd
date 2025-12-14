extends Node2D

@export var id: int

@onready var _player: Player = $Player
@onready var _base_layer: TileMapLayer = $BaseLayer

func _ready() -> void:
	_player.get_camera().limit_right = _base_layer.get_used_rect().end.x * 16
