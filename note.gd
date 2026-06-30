extends Area2D

var color_name: String = "red"
var fall_speed: float = 200.0

const TEXTURE_MAP = {
	"red":    preload("res://bolavermelha.png"),
	"blue":   preload("res://bolaazul.png"),
	"green":  preload("res://bolaverde.png"),
	"yellow": preload("res://bolaamarela.png")
}

func _ready():
	$Sprite2D.texture = TEXTURE_MAP[color_name]
	collision_layer = 1
	collision_mask  = 0

func _process(delta):
	position.y += fall_speed * delta
	if position.y > get_viewport().get_visible_rect().size.y + 100:
		queue_free()
