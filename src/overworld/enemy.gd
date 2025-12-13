class_name Enemy
extends CharacterBody2D

@export var value: int
@export var initial_hp: int
@export var attack: int

var hp: int : set = set_hp, get = get_hp


func _ready() -> void:
	hp = initial_hp


func get_hp() -> int:
	return hp


func set_hp(new: int) -> void:
	hp = new
	if hp <= 0:
		die()


func die() -> void:
	Data.set_coins(Data.get_coins() + value)
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.hit(attack)
