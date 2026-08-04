extends Control
class_name cardBase

@export var cost_lbl:Label
@export var name_lbl:Label
@export var dmg_lbl:Label
@export var health_lbl:Label
@export var zone_lbl:Label #testing only
@export var card_art:TextureRect
@export var card_glow:Sprite2D

var card_name:String
var cost:int
var health:int
var armor:int
var dmg:int
var card_data
var card_zone
var draggable:bool = false
var is_dragging:bool

signal card_selected(card)


func _ready() -> void:
	add_to_group("card_views")


func set_data(d):
	card_name = d.card_definition.card_name
	cost = d.card_definition.cost
	health = d.card_definition.max_health
	armor = d.card_definition.armor
	dmg = d.card_definition.base_dmg
	card_art.texture = d.card_definition.card_art
	card_data = d
	card_zone = d.zone
	set_text()


func set_text():
	name_lbl.text = card_name
	health_lbl.text = str(health)
	dmg_lbl.text = str(dmg)
	cost_lbl.text = str(cost)
	zone_lbl.text = card_zone
