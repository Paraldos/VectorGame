extends Node
class_name Charakter

@export var display : PackedScene
@export var strength = 0
@export var dex = 0
@export var wisdome = 0
@export var slot_index = 0
@export var actions : Array[Node]

var max_hp
var current_hp