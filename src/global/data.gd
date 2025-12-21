extends Node

signal hp_set(hp: int)
signal coins_set(coins: int)
signal gifts_set(gifts: int)

const AMOUNT_LEVELS = 8
const GRAVITY = 15

var level: int = 0 : set = set_level, get = get_level
var hp: int = 3 : set = set_hp, get = get_hp
var coins: int = 0 : set = set_coins, get = get_coins
var gifts: int = 0 : set = set_gifts, get = get_gifts
var cooldown: float = 2
var bullet_strength: int = 1
var max_hp: int = 3
var hp_level: int = 0
var cooldown_level: int = 0
var strength_level: int = 0
var position: Vector2

@onready var timer: Timer = $Timer
@onready var _coin_sfx: AudioStreamPlayer = $Coin


func get_level() -> int:
	return level


func set_level(new: int) -> void:
	level = new


func get_hp() -> int:
	return hp


func set_hp(new: int) -> void:
	hp = new
	hp_set.emit(new)


func get_coins() -> int:
	return coins


func set_coins(new: int) -> void:
	if new > coins:
		_coin_sfx.play()
	coins = new
	coins_set.emit(new)


func add_coin() -> void:
	set_coins(get_coins() + 1)


func get_gifts() -> int:
	return gifts


func set_gifts(new: int) -> void:
	gifts = new
	gifts_set.emit(new)


func add_gift() -> void:
	set_gifts(get_gifts() + 1)


func reset() -> void:
	set_level(0)
	set_hp(3)
	set_coins(0)
	set_gifts(0)
	cooldown = 2
	bullet_strength = 1
