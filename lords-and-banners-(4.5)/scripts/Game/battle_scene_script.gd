extends Control

@export var hand_ui:HBoxContainer
@export var state_lbl:Label
@export var btn:Button
@export var match_mngr:Node

@export var player_board:HBoxContainer
@export var enemy_board:HBoxContainer
@export var deck_print:Label
@export var hand_print:Label
@export var turn_owner_lbl:Label
@export var deck_button:Button

@export var deck_preview_screen:PackedScene

func _ready() -> void:
	update_debug_ui()


func update_debug_ui():
	if match_mngr.current_state == 0:
		state_lbl.text = "none"
	elif match_mngr.current_state == 1:
		state_lbl.text = "START"
	elif match_mngr.current_state == 2:
		state_lbl.text = "DRAW"
	elif match_mngr.current_state == 3:
		state_lbl.text = "DEPLOY"
	elif match_mngr.current_state == 4:
		state_lbl.text = "BATTLE"
	else: state_lbl.text = "END"

	update_labels(match_mngr.player_deck.deck_array, deck_print)
	update_labels(match_mngr.player_deck.hand_array, hand_print)

func _on_match_manager_state_changed(_prev: Variant, _next: Variant) -> void:
	update_debug_ui()
	update_turn_owner()

func update_labels(array_to_print, label):
	if label:
		if array_to_print:
			var lines = ""
			for i in array_to_print:
				lines += str(i.zone) + " " + str(i.card_definition.card_name) + "\n"
			label.text = lines

func update_turn_owner():
	print(match_mngr.current_turn_owner)
	if match_mngr.current_turn_owner == 1:
		turn_owner_lbl.text = "PLAYER"
	elif match_mngr.current_turn_owner == 2:
		turn_owner_lbl.text = "ENEMY"


func open_deck_screen():
	var deck_scene_inst = deck_preview_screen.instantiate()
	deck_scene_inst.load_deck(match_mngr.player_deck)
	add_child(deck_scene_inst)

func _on_button_pressed() -> void:
	open_deck_screen()
