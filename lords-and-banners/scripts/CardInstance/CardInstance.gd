extends RefCounted
class_name CardInstance


var card_definition:Resource
var card_view
var current_health:int
var current_attack:int
var current_armor:int
var owner
var has_acted_this_turn:bool
var is_exhausted:bool
var was_played_this_turn:bool
var zone:String = "DECK"
var status_effects:Array
