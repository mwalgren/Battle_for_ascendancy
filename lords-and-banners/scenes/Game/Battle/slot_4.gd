extends Control

var slot_index:int
var slot_owner:String
var occupied:bool

signal slot_clicked(slot_idx)



func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click"):
		slot_clicked.emit(slot_index)
		print(slot_index, " slot index")
