extends Node

signal coins_set(coins: int)

var _coins: int = 0 : set = set_coins, get = get_coins


func get_coins() -> int:
	return _coins


func set_coins(new: int) -> void:
	_coins = new
	coins_set.emit(new)


func add_coin() -> void:
	set_coins(get_coins() + 1)
