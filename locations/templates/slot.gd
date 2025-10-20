extends Node2D

@export var index : int

func _ready() -> void:
	_add_character()

func _add_character():
	for character in CharacterManager.current_characters.get_children():
		if character.slot_index == index:
			var inst = character.display.instantiate()
			inst.character = character
			inst.slot_index = index
			add_child(inst)
