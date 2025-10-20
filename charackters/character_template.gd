extends Node2D

@onready var pointer: Node2D = %pointer
@onready var button: Button = %Button

func _ready() -> void:
	pointer.visible = false

func _on_button_mouse_entered() -> void:
	pointer.visible = true

func _on_button_mouse_exited() -> void:
	pointer.visible = false
