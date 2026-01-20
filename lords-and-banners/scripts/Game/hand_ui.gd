extends Control


@export var card_scene:PackedScene


func _update_hand(new_hand):
	refresh_hand(new_hand)


func refresh_hand(hand):
	for c in get_children():
		c.queue_free()

	for card_inst in hand:
		var card_node = card_scene.instantiate()
		add_child(card_node)
		card_scene.set_data(card_inst)
