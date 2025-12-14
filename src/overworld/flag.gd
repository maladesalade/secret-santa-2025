extends Area2D

signal level_clear

@onready var _sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	Data.gifts_set.connect(_on_gifts_set)


func _on_gifts_set(gifts: int) -> void:
	if gifts == 4:
		_sprite.texture = preload("res://assets/images/spritesheets/flag_raised.png")


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if Data.gifts == 4:
			level_clear.emit()
