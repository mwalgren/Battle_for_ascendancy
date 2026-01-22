extends HBoxContainer


@export var card_scene:PackedScene

signal check_slot_playability(slot_idx)

func _ready() -> void:
	assign_slot_idx()


func refresh_board(board:Dictionary):
	for slot in get_children():
		var anchor = slot.get_node("CardAnchor")
		for child in anchor.get_children():
			anchor.remove_child(child)
	for slot_idx in board.keys():
		var new_slots = get_children()[slot_idx]
		var anchor = new_slots.get_node("CardAnchor")
		var card_view = board[slot_idx].card_view
		anchor.add_child(card_view)


func assign_slot_idx():
	var slots = get_children()
	for i in range(slots.size()):
		slots[i].slot_index = i
		slots[i].slot_owner = "player"
		slots[i].slot_clicked.connect(send_slot_data)


func send_slot_data(slot_data):
	check_slot_playability.emit(slot_data)


func reset_board():
	pass
