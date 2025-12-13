class_name Bullet
extends Area2D

@export var speed: float
var direction: int


func _physics_process(delta: float) -> void:
	position.x += speed * direction * delta


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.set_hp(body.get_hp() - Data.bullet_strength)
		queue_free()
