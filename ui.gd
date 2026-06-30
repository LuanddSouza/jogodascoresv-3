extends CanvasLayer

@onready var score_label       = $ScoreLabel
@onready var timer_label       = $TimerLabel
@onready var game_over_screen  = $GameOverScreen
@onready var final_score_label = $GameOverScreen/FinalScoreLabel
@onready var restart_button    = $GameOverScreen/RestartButton

func _ready():
	game_over_screen.visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	restart_button.process_mode = Node.PROCESS_MODE_ALWAYS
	restart_button.pressed.connect(_on_restart)
	timer_label.text = "Tempo: 30s"

func update_score(score: int):
	score_label.text = "Score: " + str(score)

func update_timer(time_left: float):
	var seconds = max(0, int(ceil(time_left)))
	timer_label.text = "Tempo: " + str(seconds) + "s"
	if seconds <= 5:
		timer_label.add_theme_color_override("font_color", Color(1, 0.3, 0.3))
	else:
		timer_label.add_theme_color_override("font_color", Color.WHITE)

func show_hit(color: String):
	_spawn_popup("+100", "green")

func show_miss():
	_spawn_popup("Errou!", "red")

func show_game_over(score: int):
	game_over_screen.visible = true
	final_score_label.text = "Pontuação Final: " + str(score)

func _spawn_popup(text: String, color: String):
	var color_map = {
		"red":    Color(1, 0.3, 0.3),
		"blue":   Color(0.3, 0.5, 1),
		"green":  Color(0.3, 1, 0.4),
		"yellow": Color(1, 0.9, 0.2)
	}
	var label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 64)
	label.add_theme_color_override("font_color", color_map.get(color, Color.WHITE))
	label.size = Vector2(300, 100)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.pivot_offset = label.size / 2
	label.position = Vector2(
		get_viewport().get_visible_rect().size.x / 2 - 150,
		get_viewport().get_visible_rect().size.y / 2 - 50
	)
	label.modulate.a = 0.0
	label.scale = Vector2(0.5, 0.5)
	add_child(label)
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 1.0, 0.15)
	tween.parallel().tween_property(label, "scale", Vector2(1.0, 1.0), 0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(label, "position:y", label.position.y - 100, 0.65).set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 0.65)
	tween.tween_callback(label.queue_free)

func _on_restart():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
