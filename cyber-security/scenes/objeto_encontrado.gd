extends Area2D
signal found(object_name)

func _ready():
	connect("input_event", Callable(self, "_on_input_event"))


func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		print("objeto encontrado ", name)
		$Sprite2D.modulate = Color(1, 1, 1, 0.3)
		emit_signal("found", name)
		queue_free()
