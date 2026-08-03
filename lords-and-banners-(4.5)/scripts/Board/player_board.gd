extends HBoxContainer
@export var match_manager:Node2D

signal selected_slot(slot)

func _ready() -> void:
	connect_slots()

#func index_slots():
	#for i in range(get_child_count()):
		#print(i, " -> ", get_children()[i].name)
	#var slots = get_children()
	#for i in slots.size():
		#slots[i].slot_owner = "player"

func reparent_card_view_to_board(card, slot_index):
	var card_view:Control = card.card_view
	if !is_instance_valid(card_view):
		return
	var anchor:Control = get_children()[slot_index].get_node("CardAnchor")

	for child in anchor.get_children():
		if child.is_in_group("card_view"):
			child.queue_free()
	card_view.reparent(anchor)

	card_view.position = Vector2.ZERO

func _on_match_manager_card_placed(card_inst: Variant, slot_idx: Variant, card_owner: Variant) -> void:
	print("UI RECEIVED card_placed:", card_inst, slot_idx, owner)
	reparent_card_view_to_board(card_inst,slot_idx)


func connect_slots():
	for slots in get_children():
		if slots.has_signal("slot_clicked"):
			slots.slot_clicked.connect(match_manager._on_player_board_selected_slot)
