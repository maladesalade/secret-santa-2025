extends Enemy

@export var speed: float


func _physics_process(_delta: float) -> void:
	velocity.x = -speed
	if not is_on_floor():
		velocity.y += Data.GRAVITY
	move_and_slide()
