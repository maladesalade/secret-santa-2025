extends Node

signal coins_set(coins: int)
signal gifts_set(level: int, gifts: int)

const AMOUNT_LEVELS = 8

var current_level: int = 0 : set = set_current_level, get = get_current_level
var coins: int = 0 : set = set_coins, get = get_coins
var _gifts: Array[int]


func _init() -> void:
	_gifts.resize(AMOUNT_LEVELS)


func get_current_level() -> int:
	return current_level


func set_current_level(new: int) -> void:
	current_level = new


func get_coins() -> int:
	return coins


func set_coins(new: int) -> void:
	coins = new
	coins_set.emit(new)


func add_coin() -> void:
	set_coins(get_coins() + 1)


func get_gifts(level: int) -> int:
	return _gifts[level]


func add_gift(level: int) -> void:
	_gifts[level] += 1
	gifts_set.emit(level, _gifts[level])
