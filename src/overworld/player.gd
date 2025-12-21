class_name Player
extends CharacterBody2D

enum State {MOVING, AUTO_MOVING, DED}

const COYOTE_TIME_WINDOW = 0.1

@export var speed: float
@export var jump_speed: float
@export var invincibility_length: float
var state: State = State.MOVING
var _direction: float
var _last_direction: float = 1
var _air_time: float
var _invincible: bool = false
var _on_cooldown: bool = false

@onready var _sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var _stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _process(_delta: float) -> void:
	if _invincible:
		visible = Engine.get_frames_drawn() % 2


func _physics_process(delta: float) -> void:
	if state == State.MOVING:
		_direction = Input.get_axis("left", "right")
		if abs(_direction) > 0.1:
			_last_direction = _direction
	elif state == State.AUTO_MOVING:
		_last_direction = 1
		_direction = 1
	elif state == State.DED:
		_last_direction = 0
		_direction = 0

	velocity.x = speed * _direction

	if is_on_floor():
		_air_time = 0
	else:
		_air_time += delta

	if (
		state == State.MOVING and
		Input.is_action_just_pressed("jump") and
		(is_on_floor() or _air_time < COYOTE_TIME_WINDOW)
	):
		velocity.y = -jump_speed
	elif not is_on_floor() or state == State.DED:
		velocity.y += Data.GRAVITY

	set_collision_mask_value(1, velocity.y >= 0 && state != State.DED)

	move_and_slide()
	play_animation()
	Data.position = position


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and event.is_action("shoot"):
			shoot()


func play_animation() -> void:
	if _direction < 0:
		_sprite.play("walk_left")
	elif _direction > 0:
		_sprite.play("walk_right")
	else:
		_sprite.stop()


func hit(hp: int) -> void:
	if _invincible:
		return

	_stream_player.play()
	Data.set_hp(Data.get_hp() - hp)
	if Data.get_hp() > 0:
		_invincible = true
		await get_tree().create_timer(invincibility_length).timeout
		_invincible = false
		visible = true
	else:
		state = State.DED


func shoot():
	if _on_cooldown:
		return

	var bullet = preload("res://src/overworld/bullet.tscn").instantiate()
	bullet.direction = _last_direction
	bullet.position = position + Vector2(_last_direction * 8, -8)
	get_parent().add_child(bullet)

	_on_cooldown = true
	Data.timer.wait_time = Data.cooldown
	Data.timer.start()
	await Data.timer.timeout
	Data.timer.stop()
	_on_cooldown = false


func get_camera() -> Camera2D:
	return $Camera2D
