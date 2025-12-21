class_name Enemy
extends CharacterBody2D

const INVINCIBILITY_LENGTH = 1

@export var value: int
@export var initial_hp: int
@export var attack: int

var hp: int : set = set_hp, get = get_hp
var invincible: bool = false

@onready var _stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _ready() -> void:
	hp = initial_hp


func _process(_delta: float) -> void:
	if invincible:
		visible = Engine.get_frames_drawn() % 2


func get_hp() -> int:
	return hp


func set_hp(new: int) -> void:
	hp = new
	if hp <= 0:
		die()


func hit(diff: int) -> void:
	if invincible:
		return

	_stream_player.play()
	set_hp(get_hp() - diff)
	invincible = true
	await get_tree().create_timer(INVINCIBILITY_LENGTH).timeout
	invincible = false
	show()


func die() -> void:
	Data.set_coins(Data.get_coins() + value)
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if not invincible:
			body.hit(attack)
