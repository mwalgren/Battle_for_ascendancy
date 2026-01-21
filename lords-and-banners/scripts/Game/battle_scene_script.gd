extends Control

@export var hand_ui:HBoxContainer
@export var state_lbl:Label
@export var btn:Button
@export var match_mngr:Node

@export var player_board:HBoxContainer
@export var enemy_board:HBoxContainer
 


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

func _on_match_manager_state_changed(_prev: Variant, _next: Variant) -> void:
	update_debug_ui()
