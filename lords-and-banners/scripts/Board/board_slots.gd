extends Control
class_name BoardSlot

var occupied:bool
var slot_index:int
var slot_owner

@export var slot_lbl:Label #debug only

signal slot_clicked(slot)

func _ready() -> void:
	slot_lbl.text = str(slot_index)


func _on_gui_input(event: InputEvent) -> void:
	if occupied:return
	if event.is_action_pressed("mouse_click"):
		if slot_owner == "player":
			slot_clicked.emit(slot_index)
