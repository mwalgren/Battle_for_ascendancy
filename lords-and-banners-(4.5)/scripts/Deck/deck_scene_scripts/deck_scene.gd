extends Control

@export var card_scene:PackedScene
@export var hbox:HBoxContainer

func _ready() -> void:
	pass


func load_deck(deck):
	for i in deck.deck_array:
		var cards = card_scene.instantiate()
		cards.set_data(i)
		hbox.add_child(cards)


func _on_button_pressed() -> void:
	queue_free()
