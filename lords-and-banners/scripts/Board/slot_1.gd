extends Control

@export var slot_idx:int = -1
var slot_owner:String
var occupied:bool

signal slot_clicked(slot_idx)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton \
	and event.pressed \
	and event.button_index == MOUSE_BUTTON_LEFT:
		print("SLOT CLICKED:", name, " idx=", slot_idx)
		emit_signal("slot_clicked", slot_idx)
