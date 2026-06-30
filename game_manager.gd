extends Node

@onready var hit_zone      = $"../HitZone"
@onready var input_handler = $"../InputHandler"
@onready var ui            = $"../UI"
@onready var note_spawner  = $"../NoteSpawner"
@onready var music = $"../Music"
@onready var miss_sound = $"../MissSound"

var score: int = 0
var game_over: bool = false
var time_left: float = 30.0

func _ready():
	input_handler.color_pressed.connect(_on_color_pressed)
	music.play()
	
func _process(delta):
	if game_over:
		return
	time_left -= delta
	ui.update_timer(time_left)
	if time_left <= 0.0:
		_end_game()

func _on_color_pressed(color: String):
	if game_over:
		return

	if hit_zone.try_hit(color):
		score += 100
		ui.update_score(score)
		ui.show_hit(color)
	else:
		miss_sound.play()
		ui.show_miss()

func _end_game():
	game_over = true
	note_spawner.stop_spawner()

	music.stop()

	get_tree().paused = true
	ui.show_game_over(score)
