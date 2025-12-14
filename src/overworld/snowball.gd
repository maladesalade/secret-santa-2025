extends Enemy

@export var speed: float


func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity.y += Data.GRAVITY
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	velocity.x = -speed
