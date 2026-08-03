extends Node2D


func _ready() -> void:
	_initialize()

func _initialize() -> void:
	print("=== core smoke test ===")

	var reg_ok = cardRegistry.has("A001") and cardRegistry.has("A002")
	print("registry has A001, A002: ", reg_ok, "  (expect true)")

	var dd = load("res://resources/default_decks/poison_master.tres")
	var dl := DeckList.new()
	dl.build_from_default(dd)
	print("decklist total: ", dl.get_total(), "  (expect 10)")

	var deck := DeckInstance.new()
	deck.build_from_decklist(dl)
	print("deck built: ", deck.get_deck_size(), "  (expect 10)")

	deck.draw(3)
	print("after draw(3) -> hand: ", deck.hand_array.size(), " deck: ", deck.deck_array.size(), "  (expect 3 / 7)")

	var card = deck.hand_array[0]
	deck.play_from_hand(card, 0)
	print("after play -> hand: ", deck.hand_array.size(), " zone: ", card.zone, "  (expect 2 / BOARD)")
	print("board_array: ", deck.board_array.size(), " board_map: ", deck.board_map.size())

	var passed = reg_ok and dl.get_total() == 10 and deck.get_deck_size() == 10 \
		and deck.hand_array.size() == 2 and card.zone == "BOARD"
	print("=== ", "PASS" if passed else "CHECK OUTPUT", " ===")
