extends Control

@onready var _hearts: TextureRect = $Hearts
@onready var _bullet: TextureProgressBar = $Bullet
@onready var _gifts: TextureRect = $Gifts
@onready var _coins_label: Label = $Coins/Label


func _ready() -> void:
	_bullet.max_value = Data.cooldown
	update_hp(Data.hp)
	update_gifts(Data.gifts)
	update_coins(Data.coins)

	Data.hp_set.connect(update_hp)
	Data.gifts_set.connect(update_gifts)
	Data.coins_set.connect(update_coins)


func _process(_delta: float) -> void:
	if Data.timer.is_stopped():
		_bullet.value = Data.cooldown
	else:
		_bullet.value = Data.cooldown - Data.timer.time_left


func update_hp(hp: int) -> void:
	_hearts.size.x = hp * 16


func update_gifts(gifts: int) -> void:
	_gifts.size.x = gifts * 16


func update_coins(coins: int) -> void:
	_coins_label.text = "%d G" % coins
