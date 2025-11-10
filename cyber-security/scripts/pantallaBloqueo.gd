extends Node2D

@onready var password_input = $Panel/VBoxContainer/PasswordInput
@onready var error_label = $Panel/VBoxContainer/ErrorLabel
@onready var enter_button = $Panel/VBoxContainer/EnterButton

var correct_password = "1234" 

func _ready():
	error_label.visible = false
	enter_button.pressed.connect(_on_enter_pressed)
	password_input.text_submitted.connect(_on_enter_pressed) 

func _on_enter_pressed(unused_arg = null):
	var entered = password_input.text
	if entered == correct_password:
		_unlock_monitor()
		error_label.visible = true
		error_label.text = "Iniciaste sesion"

	else:
		error_label.visible = true
		error_label.text = "❌ Clave incorrecta"
		password_input.text = ""
		password_input.grab_focus()

func _unlock_monitor():
	get_tree().change_scene_to_file("res://scenes/Monitor.tscn")
