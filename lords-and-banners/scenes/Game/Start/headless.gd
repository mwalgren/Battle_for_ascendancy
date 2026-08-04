extends SceneTree

var pm = "res://resources/default_decks/poison_master.tres"
var current_deck_list = pm.default_deck

func _init() -> void:
	var deck := DeckInstance.new()
	deck.build_from_decklist(current_deck_list)
	deck.draw(3)
	print("hand: ", deck.hand_array.size(), " deck: ", deck.deck_array.size())
	deck.play_from_hand(deck.hand_array[0], 0)
	print("board: ", deck.board_array.size(), " hand: ", deck.hand_array.size())
	quit()
