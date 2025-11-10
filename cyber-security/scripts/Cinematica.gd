extends Node2D

@onready var dialogue_text = $DialogueBox/Texto
@onready var next_button = $DialogueBox/Button
@onready var animation_player = $AnimationPlayer

var dialogues = [
	"¡Hola! Bienvenido a nuestro juego.",
	"En este mundo tendrás que sobrevivir, explorar y descubrir secretos ocultos.",
    "Prepárate... la aventura está por comenzar."
]

var current_index = 0

func _ready():
	next_button.pressed.connect(_on_next_pressed)
	show_dialogue()

func show_dialogue():
	dialogue_text.text = dialogues[current_index]

func _on_next_pressed():
	if current_index < dialogues.size() - 1:
		current_index += 1
		show_dialogue()
	else:
		# Cambiar a la siguiente escena (por ejemplo, el menú principal)
		get_tree().change_scene_to_file("res://scenes/nivel_1.tscn")
