extends Control

@export var hand_ui:HBoxContainer
@export var state_lbl:Label
@export var btn:Button
@export var match_mngr:Node
 

func _ready() -> void:
	update_debug_ui()


func update_debug_ui():
	state_lbl.text = str(match_mngr.current_state)

func _on_match_manager_state_changed(_prev: Variant, _next: Variant) -> void:
	update_debug_ui()
