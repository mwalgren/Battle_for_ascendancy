extends HBoxContainer

signal selected_slot(slot)

func _ready() -> void:
	index_slots()

func index_slots():
	var slots = get_children()
	for i in slots.size():
		slots[i].slot_index = i
		slots[i].slot_owner = "player"


func _on_slot_1_slot_clicked(slot_idx: Variant) -> void:
	selected_slot.emit(slot_idx)

func _on_slot_2_slot_clicked(slot_idx: Variant) -> void:
	selected_slot.emit(slot_idx)

func _on_slot_3_slot_clicked(slot_idx: Variant) -> void:
	selected_slot.emit(slot_idx)

func _on_slot_4_slot_clicked(slot_idx: Variant) -> void:
	selected_slot.emit(slot_idx)
