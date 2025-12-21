extends Enemy


@export var speed: float = 150
@export var move_interval: float = 1.0
@export var stop_interval: float = 1.0
@export var min_dist: int = 200
var _active: bool = false

@onready var _sprite: Sprite2D = $Sprite2D


func _physics_process(delta: float) -> void:
	var dist = position.x - Data.position.x
	if abs(dist) < min_dist:
		move()
	if not is_on_floor():
		velocity.y += Data.GRAVITY
	move_and_slide()


func move() -> void:
	if _active:
		return
	_active = true
	while true:
		var diff = position.x - Data.position.x
		velocity.x = 0
		if abs(diff) > min_dist:
			_active = false
			return
		await get_tree().create_timer(stop_interval).timeout
		velocity.x = - sign(diff) * speed
		if diff > 0:
			_sprite.frame_coords.x = 0
		else:
			_sprite.frame_coords.x = 1
		await get_tree().create_timer(move_interval).timeout
