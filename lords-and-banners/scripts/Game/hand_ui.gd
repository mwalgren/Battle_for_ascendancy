extends Control


@export var card_scene:PackedScene
@export var card_container:HBoxContainer

func _update_hand(new_hand):
	refresh_hand(new_hand)


func refresh_hand(hand):
	for c in card_container.get_children():
		c.queue_free()

	for card_inst in hand:
		var card_node = card_scene.instantiate()
		card_container.add_child(card_node)
		card_node.set_data(card_inst)


func _on_match_manager_hand_changed(new_hand: Variant) -> void:
	_update_hand(new_hand)
	print(new_hand)
