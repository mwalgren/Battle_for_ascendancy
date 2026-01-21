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
var current_zone:ZONE
var currently_selected_card


#decks 
var player_deck:DeckInstance
var enemy_deck#:EnemyDeckInstance

#ui
@export var hand:HBoxContainer
@export var player_board:HBoxContainer

#decklist
var _current_deck_list:DeckList = GameManager.current_deck_list

#signals
signal state_changed(prev, next)
signal hand_changed(new_hand)
signal board_changed(new_board)


func _ready() -> void:
	reset_board()
	_build_player_deck(_current_deck_list)


func reset_board():
	turn_num = 0
	set_state(TURN_STATES.START)


func _build_player_deck(_deck_list:DeckList):
	var deck_inst = DeckInstance.new()
	deck_inst.build_from_decklist(_deck_list)
	player_deck = deck_inst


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
					print(player_deck.hand_array, "Current Hand") #debug only
				else: 
					player_deck.draw(1) #debug only 
					hand_changed.emit(player_deck.hand_array)

		TURN_STATES.DEPLOY:
			next_state = TURN_STATES.BATTLE

		TURN_STATES.BATTLE:
			next_state = TURN_STATES.END

		TURN_STATES.END:
			next_state = TURN_STATES.START
			next_player(next_turn_owner)


func switch_next_state():
	set_state(next_state)
	state_changed.emit(current_state, next_state)


func next_player(next_owner):
	if current_turn_owner == next_owner:return
	match next_owner:
		TURN_OWNER.PLAYER:
			current_turn_owner = TURN_OWNER.PLAYER
			next_turn_owner = TURN_OWNER.ENEMY

		TURN_OWNER.ENEMY:
			current_turn_owner = TURN_OWNER.ENEMY
			next_turn_owner = TURN_OWNER.PLAYER


func _on_button_pressed() -> void: #debug only
	switch_next_state()


func _on_draw_pressed() -> void: #debug only
	if current_state == TURN_STATES.DRAW:
		player_deck.draw(1)
		hand_changed.emit(player_deck.hand_array)
	else: print("Cannot Draw During Non-Draw State")


func _on_hand_card_in_hand_clicked(card: Variant) -> void:
	currently_selected_card = card
	check_playable()


func check_playable() -> bool:
	if currently_selected_card == null:return false
	if currently_selected_card.has_acted_this_turn:return false
	if current_state != TURN_STATES.DEPLOY:return false
	if player_deck.hand_array.has(currently_selected_card):
		print("Card found in hand array")
		return true
	else: return false



func _on_player_board_up_to_match_manager() -> void:
	player_deck.play_from_hand(currently_selected_card)
	board_changed.emit(player_deck.board_array)
