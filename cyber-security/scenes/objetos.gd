extends Node2D

@onready var objects_container = get_node("../Objetos")
@onready var label = get_node("../UI/Label")
var objects_left = []

func _ready():
	# Verificamos que objects_container exista
	if objects_container :
		# Guardamos los objetos a encontrar
		for obj in objects_container.get_children():
			objects_left.append(obj.name)
			if obj.has_signal("found"):
				obj.connect("found", Callable(self, "_on_object_found"))
		_update_label()
	else:
		push_error("objects_container no está definido o no existe en la escena")

func _on_object_found(object_name):
	objects_left.erase(object_name)
	_update_label()
	if objects_left.is_empty():
		label.text = "¡Has encontrado todos los objetos! 🎉"

func _update_label():
	label.text = "Objetos restantes: " + ", ".join(objects_left)
