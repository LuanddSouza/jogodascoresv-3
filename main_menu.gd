extends Control

func _ready():
	$VBoxContainer/StartButton.pressed.connect(_on_start)

func _on_start():
	get_tree().change_scene_to_file("res://main.tscn")
