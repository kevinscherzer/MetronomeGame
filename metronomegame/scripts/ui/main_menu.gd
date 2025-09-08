extends Control

@onready var start_button: Button = $VBoxContainer/StartButton
@onready var options_button: Button = $VBoxContainer/OptionsButton
@onready var exit_button: Button = $VBoxContainer/ExitButton
const TEST_SCENE = preload("res://scenes/test_scene.tscn")

func _ready() -> void:
	get_tree().paused = true
	start_button.pressed.connect(on_start_button_pressed)
	options_button.pressed.connect(on_options_button_pressed)
	exit_button.pressed.connect(on_exit_button_pressed)


func on_start_button_pressed():
	get_tree().paused = false
	var scene_instance = TEST_SCENE.instantiate() as Node2D
	get_parent().add_child(scene_instance)
	queue_free()


func on_options_button_pressed():
	pass
	

func on_exit_button_pressed():
	get_tree().quit()
