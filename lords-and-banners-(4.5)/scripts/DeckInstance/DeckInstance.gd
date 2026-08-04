extends RefCounted
class_name DeckInstance


var deck_array:Array = []
var hand_array:Array = []
var graveyard_array:Array = []
var board_array:Array = []
var board_map:Dictionary = {}


func reset_deck():
	deck_array = []
	hand_array = []
	graveyard_array = []
	board_array = []
	board_map = {}


func build_from_decklist(deck:DeckList):
	if !deck:
		return
	var curr_deck = deck.as_manifest()
	for id in curr_deck.keys():
		var card = cardRegistry.get_card(id)
		var count = curr_deck[id]
		for n in range(count):
			var card_instance = create_card_inst(card)
			card_instance.zone = "DECK"
			deck_array.append(card_instance)
	deck_array.shuffle()


func draw(n:int = 1):
	if deck_array.is_empty():
		push_error("No cards left in deck")
		return
	if deck_array.size() < n:
		push_error("Not enough cards in the draw pile")
		return 
	for num in range(n):
		var card_to_draw = deck_array.pop_front()
		card_to_draw.zone = "HAND"
		hand_array.append(card_to_draw)

func play_from_hand(card, board_slot_idx):
	if hand_array.has(card):
			card.zone = "BOARD"
			print("PLAY:", card, " zone:", card.zone)
			hand_array.erase(card)
			board_map[board_slot_idx] = card
	else: push_error("Card not found in Hand Array")

func discard(card:CardInstance):
	graveyard_array.append(card)


func is_deck_empty() ->bool:
	return deck_array.is_empty()

func get_deck_size():
	return deck_array.size()


func create_card_inst(card):
	var card_instance = CardInstance.new()
	card_instance.card_definition = card
	card_instance.current_attack = card.base_dmg
	card_instance.current_health = card.max_health
	card_instance.current_armor = card.armor
	return card_instance
