extends Control


@export var hero_icon:TextureRect
@export var hero_class_title:Label
@export var hero_class_subtitle:RichTextLabel
@export var btn:Button
var _data:DefaultDeck

#signal hero_selected(data:Resource)

func set_data(data:DefaultDeck):
	hero_icon.texture = data.hero_icon
	hero_class_title.text = data.hero_class
	hero_class_subtitle.text = data.hero_subclass
	_data = data

func reset_data():
	hero_icon = null
	hero_class_title.text = ""
	hero_class_subtitle.text = ""

func _on_button_pressed() -> void:
	if _data != null:
		GameManager.default_deck_selected = _data
		print(GameManager.default_deck_selected, "deck selected")
		build_deck_from_default()
		next_scene()
	else: push_error("Deck Not Found")

func next_scene():
	get_tree().change_scene_to_file("res://scenes/Game/Battle/Battle_scene.tscn")

func build_deck_from_default():
		var deck_list_instance = DeckList.new()
		deck_list_instance.build_from_default(_data)
		GameManager.set_decklist(deck_list_instance)
