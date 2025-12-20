extends Button
class_name ShopButton

var img_link: StringName
var stat: String
var amount_str: String
var amount: int
var cost: int
var hovered: bool = false

@onready var _texture: NinePatchRect = $NinePatchRect
@onready var _label1: RichTextLabel = $NinePatchRect/RichTextLabel
@onready var _label2: RichTextLabel = $NinePatchRect/RichTextLabel2


func set_fields() -> void:
	_label1.text = "[img]%s[/img] %s %s" % [img_link, amount_str, stat]
	_label2.text = "[img]assets/images/ui/coin_smol.png[/img] %d G" % cost


func _on_mouse_exited() -> void:
	_texture.texture = preload("res://assets/images/ui/btn_notpressed.png")
	hovered = false


func _on_mouse_entered() -> void:
	_texture.texture = preload("res://assets/images/ui/btn_pressed.png")
	hovered = true
