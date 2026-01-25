extends Control


@export var card_scene:PackedScene
@export var card_container:HBoxContainer

signal card_in_hand_clicked(card)

func _update_hand(new_hand):
	refresh_hand(new_hand)


func refresh_hand(hand):
	for c in card_container.get_children():
		c.queue_free()

	for card_inst in hand:
		var card_node = card_scene.instantiate()
		card_node.card_selected.connect(update_card_selected)
		card_container.add_child(card_node)
		card_inst.zone = "HAND"
		card_node.set_data(card_inst)
		card_inst.card_view = card_node
		card_node.set_text()


func _on_match_manager_hand_changed(new_hand: Variant) -> void:
	_update_hand(new_hand)
	print(new_hand)


func update_card_selected(card_instance):
	card_in_hand_clicked.emit(card_instance)
