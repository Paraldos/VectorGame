extends CanvasLayer

var test_location = preload("res://locations/dungeon.tscn")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_packed(test_location)
