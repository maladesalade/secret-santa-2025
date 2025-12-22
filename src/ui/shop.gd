extends ColorRect


var _skip_hovered: bool = false

@onready var _button1: ShopButton = $ShopButton
@onready var _button2: ShopButton = $ShopButton2
@onready var _label: RichTextLabel = $RichTextLabel
@onready var _skip_texture: NinePatchRect = $SkipButton/NinePatchRect
@onready var upgrades = [
	{
		"img_link": &"assets/images/ui/heart_smol.png",
		"stat": "HP",
		"cost": 20 + Data.hp_level * 10,
		"amount": 1,
		"amount_str": "+1"
	},
	{
		"img_link": &"assets/images/ui/clock_smol.png",
		"stat": "Cooldown",
		"cost": 20 + Data.cooldown_level * 10,
		"amount": - 0.4,
		"amount_str": "-0.4s"
	},
	{
		"img_link": &"assets/images/ui/gun_smol.png",
		"stat": "Strength",
		"cost": 20 + Data.strength_level * 10,
		"amount": 1,
		"amount_str": "+1"
	}
]

func _ready() -> void:
	MusicManager.play_music(preload("res://assets/audio/music/shop.ogg"))
	var stat = upgrades[randi() % 3]
	_button1.img_link = stat.img_link
	_button1.stat = stat.stat
	_button1.cost = stat.cost
	_button1.amount = stat.amount
	_button1.amount_str = stat.amount_str
	_button1.set_fields()
	stat = upgrades[randi() % 3]
	_button2.img_link = stat.img_link
	_button2.stat = stat.stat
	_button2.cost = stat.cost
	_button2.amount = stat.amount
	_button2.amount_str = stat.amount_str
	_button2.set_fields()
	_label.text = "Balance: [img]assets/images/ui/coin_smol.png[/img] %s G" % Data.get_coins()


func _on_mouse_entered() -> void:
	_skip_texture.texture = preload("res://assets/images/ui/btn_pressed.png")
	_skip_hovered = true


func _on_mouse_exited() -> void:
	_skip_texture.texture = preload("res://assets/images/ui/btn_notpressed.png")
	_skip_hovered = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if _button1.hovered:
			handle_btn1()
		elif _button2.hovered:
			handle_btn2()
		elif _skip_hovered:
			handle_btn3()


func handle_btn1() -> void:
	if Data.get_coins() < _button1.cost:
		return
	match _button1.stat:
		"HP":
			Data.max_hp += _button1.amount
			Data.hp_level += 1
		"Cooldown":
			Data.cooldown -= _button1.amount
			Data.cooldown_level += 1
		"Strength":
			Data.bullet_strength += _button1.amount
			Data.strength_level += 1
	Data.set_coins(Data.get_coins() - _button1.cost)
	next()


func handle_btn2() -> void:
	if Data.get_coins() < _button2.cost:
		return
	match _button2.stat:
		"HP":
			Data.max_hp += _button2.amount
			Data.hp_level += 1
		"Cooldown":
			Data.cooldown -= _button2.amount
			Data.cooldown_level += 1
		"Strength":
			Data.bullet_strength += _button2.amount
			Data.strength_level += 1
	Data.set_coins(Data.get_coins() - _button2.cost)
	next()


func handle_btn3() -> void:
	next()


func next() -> void:
	Data.set_hp(Data.max_hp)
	Data.set_gifts(0)
	get_tree().change_scene_to_file("res://data/levels/level%d.tscn" % (Data.level + 1))
