extends Node2D


#Turn owner variables and enum
enum TURN_OWNER {NONE,PLAYER, ENEMY} 
var current_turn_owner:TURN_OWNER
var next_turn_owner:TURN_OWNER


#Turn states, enum and variables
enum TURN_STATES{NONE, START, DRAW, DEPLOY, BATTLE, END}
var next_state:TURN_STATES
var current_state:TURN_STATES
var turn_num:int = 0


#zone arrays and variables
enum ZONE {BOARD, HAND, DISCARD, DECK, GRAVEYARD}
var _currently_selected_card:CardInstance
var _currently_selected_slot_idx:int = -1


#deck variables
var player_deck:DeckInstance
var enemy_deck#:EnemyDeckInstance

#ui nodes
@export var hand:HBoxContainer
@export var player_board:HBoxContainer
@export var board_blcker:Panel


#decklist
var _current_deck_list:DeckList = GameManager.current_deck_list

#signals
signal state_changed(prev, next)
signal hand_changed(new_hand:Array)
signal card_placed(card_inst, slot_idx, card_owner)

func _ready() -> void:
	reset_board()
	_build_player_deck(_current_deck_list)
	current_turn_owner = TURN_OWNER.PLAYER
	next_turn_owner = TURN_OWNER.ENEMY

#reset board for play
func reset_board():
	turn_num = 0
	set_state(TURN_STATES.START)

#build the player deck instance
func _build_player_deck(_deck_list:DeckList):
	var deck_inst = DeckInstance.new()
	deck_inst.build_from_decklist(_deck_list)
	player_deck = deck_inst

#state machine
func set_state(state:TURN_STATES):
	if state == current_state:return
	current_state = state

	match state: 
		TURN_STATES.NONE:
			next_state = TURN_STATES.START

		TURN_STATES.START:
			turn_num += 1
			next_state = TURN_STATES.DRAW

		TURN_STATES.DRAW:
			next_state = TURN_STATES.DEPLOY
			if current_turn_owner == TURN_OWNER.PLAYER:
				if turn_num < 2: 
					player_deck.draw(1) #debug only 
					hand_changed.emit(player_deck.hand_array)
				else: 
					player_deck.draw(1)
					hand_changed.emit(player_deck.hand_array)

		TURN_STATES.DEPLOY:
			next_state = TURN_STATES.BATTLE

		TURN_STATES.BATTLE:
			next_state = TURN_STATES.END

		TURN_STATES.END:
			next_state = TURN_STATES.START
			next_player(next_turn_owner)

#manually switch states
func switch_next_state():
	set_state(next_state)
	state_changed.emit(current_state, next_state)

#switch player turn order
func next_player(next_owner):
	if current_turn_owner == next_owner:return
	match next_owner:
		TURN_OWNER.PLAYER:
			current_turn_owner = TURN_OWNER.PLAYER
			next_turn_owner = TURN_OWNER.ENEMY

		TURN_OWNER.ENEMY:
			current_turn_owner = TURN_OWNER.ENEMY
			next_turn_owner = TURN_OWNER.PLAYER

#debug testing may end up keeping
func _on_button_pressed() -> void: #debug only
	switch_next_state()

# signal socket takes in the players selected slot and stores it. Needs validity check added
func _on_player_board_selected_slot(slot: Variant) -> void:
		_currently_selected_slot_idx = slot
		try_commit_play()

# signal socket takes in the players selected card and stores it. Needs validity check added
func _on_hand_card_play_requested(card: Variant) -> void:
	if can_play_card(card):
		_currently_selected_card = card
		board_blcker.visible = false
	else: 
		push_warning("can_play_card() error : Card is not Valid") #debug

#card validator
func can_play_card(card:CardInstance) -> bool:
	#checks : 
	if card == null: 
		push_warning("can_play_card() error : Card is Null") #debug
		return false
	if current_state != TURN_STATES.DEPLOY:
		push_warning("can_play_card() error : Cant Deploy on Non-Deploy Phase") #debug
		return false
	if not player_deck.hand_array.has(card):
		push_warning("can_play_card() error : Card Not Found in Hand") #debug
		return false
	if current_turn_owner != TURN_OWNER.PLAYER:
		push_warning("can_play_card() error : Card Owner is Not Player") #debug
		return false
	if card.has_acted_this_turn:
		push_warning("can_play_card() error : Card is exhausted and Cannot Act Again") #debug
		return false
	# player has enough mana to play the card 
	
	return true

func can_place_in_slot(slot_idx:int) -> bool:
	# potential future checks : 
	# slot index < max number of slots
	if not player_deck.board_map.has(slot_idx):
		return true
	else:
		push_error("Board slot already occupied")
		return false

func try_commit_play():
	print("TRY:", _currently_selected_card, "slot:", _currently_selected_slot_idx) #debug
	if _currently_selected_card == null: return
	if _currently_selected_slot_idx == null or _currently_selected_slot_idx == -1 : return
	if not can_play_card(_currently_selected_card):return
	if not can_place_in_slot(_currently_selected_slot_idx):return
	commit_play(_currently_selected_card, _currently_selected_slot_idx)
	_currently_selected_card = null
	_currently_selected_slot_idx = -1

func commit_play(card,slot_idx):
	print("BEFORE WRITE keys:", player_deck.board_map.keys())
	player_deck.play_from_hand(card,slot_idx)
	print("AFTER WRITE keys:", player_deck.board_map.keys())
	hand_changed.emit(player_deck.hand_array)
	card_placed.emit(card,slot_idx,card.owner)
