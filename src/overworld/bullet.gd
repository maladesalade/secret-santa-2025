class_name Bullet
extends Area2D

@export var speed: float
@export var lifespan: float
var direction: int
var elapsed: float = 0



func _physics_process(delta: float) -> void:
	elapsed += delta
	if elapsed >= lifespan:
		queue_free()
	position.x += speed * direction * delta


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.hit(Data.bullet_strength)
		queue_free()
