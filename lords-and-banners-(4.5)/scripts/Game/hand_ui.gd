extends Control


@export var card_scene:PackedScene
@export var card_container:HBoxContainer

signal card_play_requested(card)

func build_hand(hand):
	for card in hand:
		if card.card_view != null and !is_instance_valid(card.card_view):
			card.card_view = null

		if is_instance_valid(card.card_view):
			continue
		var card_view = card_scene.instantiate()
		card_view.card_selected.connect(request_card_play)
		card_view.set_data(card)
		card_view.set_text()

		card.card_view = card_view
		card_container.add_child(card_view)

	card_container.queue_sort()
	await get_tree().process_frame

func reset_hand():
	for i in card_container.get_children():
		card_container.remove_child(i)

func _on_match_manager_hand_changed(new_hand: Array) -> void:
	build_hand(new_hand)

func request_card_play(card):
	card_play_requested.emit(card)
