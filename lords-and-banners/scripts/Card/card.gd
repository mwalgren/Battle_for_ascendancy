extends Control
class_name cardBase

@export var effect_badge_scn:PackedScene
@export var effects_container:VBoxContainer
@export var cost_lbl:Label
@export var name_lbl:Label
@export var dmg_lbl:Label
@export var health_lbl:Label
@export var zone_lbl:Label #testing only
@export var glow:TextureRect

var card_name:String
var cost:int
var health:int
var armor:int
var dmg:int
var art:Texture
var card_data
var card_zone
var playable:bool

signal card_selected(card)


func _ready() -> void:
	add_to_group("card_views")
	playable = true
	card_pulse()

func set_data(d):
	card_name = d.card_definition.card_name
	cost = d.card_definition.cost
	health = d.card_definition.max_health
	armor = d.card_definition.armor
	dmg = d.card_definition.base_dmg
	art = d.card_definition.card_art
	card_data = d
	card_zone = d.zone
	set_text()
	if d.status_effects.size() > 0:
		_set_effect_badge(d.status_effects)


func set_text():
	name_lbl.text = card_name
	health_lbl.text = str(health)
	dmg_lbl.text = str(dmg)
	cost_lbl.text = str(cost)
	zone_lbl.text = card_zone

func _set_effect_badge(effects:Array):
	for c in effects_container.get_children():
		c.queue_free()

	for e in effects:
		var effect_inst = effect_badge_scn.instantiate()
		effect_inst.set_icon(e.icon)
		effects_container.add_child(effect_inst)

func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click"):
		card_selected.emit(card_data)

func card_pulse():
	if playable:
		glow.visible = true
		var tween = get_tree().create_tween()
		tween.tween_property(glow, "self_modulate:a", 1.0, 0.4)
		tween.tween_property(glow, "self_modulate:a", 0.2, 0.4)
