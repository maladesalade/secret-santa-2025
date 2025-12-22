extends Enemy

@export var bullet_speed: int = 100
@export var cooldown: float = 1.5
@export var min_dist: int = 300
var _active: bool = false


func _ready() -> void:
	super._ready()


func _process(_delta: float) -> void:
	super._process(_delta)
	act()


func act() -> void:
	if _active:
		return
	_active = true
	var bullet_scene = preload("res://src/overworld/enemy_bullet.tscn")
	while true:
		if abs(position.x - Data.position.x) > min_dist:
			_active = false
			return
		var bullet = bullet_scene.instantiate() as EnemyBullet
		bullet.position = position
		bullet.speed = bullet_speed
		bullet.direction = sign(Data.position.x - position.x)
		add_sibling(bullet)
		await get_tree().create_timer(cooldown).timeout
