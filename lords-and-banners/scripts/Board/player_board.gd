extends HBoxContainer


@export var card_scene:PackedScene
@export var board_slot_scn:PackedScene
var slots = 5
var slot_array:Array = []

signal up_to_match_manager

func _ready() -> void:
	add_player_slots()


func add_player_slots():
	for i in range(slots):
		var slot_instance = board_slot_scn.instantiate()
		slot_array.append(slot_instance)
		slot_instance.slot_clicked.connect(update_manager)
		slot_instance.slot_index = i + 1
		slot_instance.slot_owner = "player"
		print(slot_instance.slot_index, " <- My Current Slot Index")
		add_child(slot_instance)


func refresh_board(board):

	for card_inst in board:
		var card_node = card_scene.instantiate()
		add_child(card_node)
		card_inst.zone = "BOARD"
		card_node.set_data(card_inst)
		card_node.set_text()

func update_manager():
	up_to_match_manager.emit()
