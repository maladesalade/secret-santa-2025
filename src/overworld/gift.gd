extends Area2D

@onready var _sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	_sprite.play("spin")


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Data.add_gift(Data.get_current_level())
		queue_free()
