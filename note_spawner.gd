extends Node2D

var note_scene: PackedScene = preload("res://Note.tscn")

const LANES = {
	"red":    40.0,
	"blue":   318.0,
	"green":  604.0,
	"yellow": 875.0
}

const COLORS = ["red", "blue", "green", "yellow"]

var spawn_interval: float = 1.5
var timer: Timer

func _ready():
	timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.one_shot = false
	timer.autostart = true
	timer.timeout.connect(_spawn_note)
	add_child(timer)

func stop_spawner():
	timer.stop()

func _spawn_note():
	var color = COLORS[randi() % COLORS.size()]
	var note = note_scene.instantiate()
	note.color_name = color
	note.position = Vector2(LANES[color], -100)
	get_parent().add_child(note)
