extends Control

@onready var _hearts: TextureRect = $Hearts
@onready var _bullet: TextureProgressBar = $Bullet
@onready var _gifts: TextureRect = $Gifts


func _ready() -> void:
	update_hp(Data.hp)
	update_gifts(Data.gifts)

	Data.gifts_set.connect(update_gifts)


func update_hp(hp: int) -> void:
	_hearts.size.x = hp * 16


func update_gifts(gifts: int) -> void:
	_gifts.size.x = gifts * 16
