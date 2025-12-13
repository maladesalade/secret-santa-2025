extends CharacterBody2D

const GRAVITY = 15
const COYOTE_TIME_WINDOW = 0.1

@export var speed: float
@export var jump_speed: float
var _direction: float
var _air_time: float

@onready var _sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
    _direction = Input.get_axis("left", "right")

    velocity.x = speed * _direction

    if is_on_floor():
        _air_time = 0
    else:
        _air_time += delta

    if Input.is_action_just_pressed("jump") and (is_on_floor() or _air_time < COYOTE_TIME_WINDOW):
        velocity.y = -jump_speed
    elif not is_on_floor():
        velocity.y += GRAVITY

    move_and_slide()
    play_animation()

    set_collision_mask_value(1, velocity.y >= 0)


func play_animation() -> void:
    if _direction < 0:
        _sprite.play("walk_left")
    elif _direction > 0:
        _sprite.play("walk_right")
    else:
        _sprite.stop()
