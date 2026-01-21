extends HBoxContainer


@export var card_scene:PackedScene

signal up_to_match_manager

func _ready() -> void:
	pass

#need to add children to group "player_slots" because need to validate that slots  

func refresh_board(board):

	for card_inst in board:
		var card_node = card_scene.instantiate()
		add_child(card_node)
		card_inst.zone = "BOARD"
		card_node.set_data(card_inst)
		card_node.set_text()

func update_manager():
	up_to_match_manager.emit()



#Yep, I know. Its DISGUSTANG.
func _on_slot_1_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.


func _on_slot_2_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.


func _on_slot_3_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.


func _on_slot_4_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.
