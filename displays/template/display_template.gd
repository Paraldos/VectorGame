extends Node2D

@onready var pointer: Node2D = %pointer
@onready var button: Button = %Button
var selected = false
var slot_index
var character
var hero = false

func _ready() -> void:
	SignalManager.charakter_selected.connect(_on_charakter_selected)
	pointer.visible = false
	hero = slot_index <= 2

func _on_charakter_selected():
	selected = false
	pointer.visible = selected

func _on_button_mouse_entered() -> void:
	if selected: return
	pointer.visible = true

func _on_button_mouse_exited() -> void:
	if selected: return
	pointer.visible = false

func _on_button_pressed() -> void:
	SignalManager.charakter_selected.emit()
	selected = true
	pointer.visible = true
