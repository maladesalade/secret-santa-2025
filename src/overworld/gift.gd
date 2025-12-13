extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Data.add_gift()
		queue_free()
