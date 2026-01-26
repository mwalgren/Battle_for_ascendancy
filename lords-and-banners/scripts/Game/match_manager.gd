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
var _currently_selected_card
var _currently_selected_slot_idx


#deck variables
var player_deck:DeckInstance
var enemy_deck#:EnemyDeckInstance

#ui nodes
@export var hand:HBoxContainer
@export var player_board:HBoxContainer


#decklist
var _current_deck_list:DeckList = GameManager.current_deck_list

#signals
signal state_changed(prev, next)
signal hand_changed(new_hand:Array)

func _ready() -> void:
	reset_board()
	_build_player_deck(_current_deck_list)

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
			if TURN_OWNER.PLAYER:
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
	if slot:
		_currently_selected_slot_idx = slot

# signal socket takes in the players selected card and stores it. Needs validity check added
func _on_hand_card_play_requested(card: Variant) -> void:
	_currently_selected_card = card

#card validator
func can_play_card(card:CardInstance):
	#checks : 
	# slot index < max number of slots
	# slot isnt occupied (player_deck.board_map.has(slot_idx)
	pass

func can_place_in_slot(slot_idx:int):
	# checks : 
	# card is not null
	# must be the deploy state
	# card must be in hand (check hand array for card)
	# card.owner is player 
	# card is not exhausted (has already acted this turn)
	# player has enough mana to play the card
	pass
