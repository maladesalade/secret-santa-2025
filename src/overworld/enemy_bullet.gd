extends Enemy
class_name EnemyBullet

var speed: float
var direction: int


func _ready() -> void:
	super._ready()
	velocity.x = speed * direction


func _physics_process(_delta: float) -> void:
	move_and_slide()
