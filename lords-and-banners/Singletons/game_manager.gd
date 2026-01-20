extends Node


var current_game_mode # standard, endless, ranked
var current_rule_set # current ruleset as a resource
var current_deck_list:DeckList # current deck for player 
var current_loadout_ruleset # banner ruleset, etc
var default_deck_selected:DefaultDeck #Sets default deck since no deck builder yet

func reset_session():
	current_game_mode = null
	current_rule_set = null
	current_deck_list = null
	current_loadout_ruleset = null
	default_deck_selected = null


func set_deck_rule_set(rules):
	if !rules:
		push_error("No Rule Set Found")
		return
	current_rule_set = rules


func set_loadout_ruleset(loadout):
	if !loadout:
		push_error("No Loadout Set")
		return
	current_loadout_ruleset = loadout


func set_game_mode(mode:String):
	if !mode:
		push_error("No Mode Selected")
		return
	current_game_mode = mode


func set_decklist(deck:DeckList):
	if !deck:return
	current_deck_list = deck


func get_ruleset():return current_rule_set

func get_loadout_rules():return current_loadout_ruleset

func get_game_mode():return current_game_mode

func get_decklist():return current_deck_list
