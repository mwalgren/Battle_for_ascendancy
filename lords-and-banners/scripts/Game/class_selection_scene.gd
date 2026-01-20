extends Control


@export var grid:GridContainer
@export var card:PackedScene

var _path:String = "res://resources/default_decks/"
var _res_array:Array[Resource]



func _ready() -> void:
	_fetch_resources(_path)
	populate_grid(_res_array)

func _fetch_resources(path):
	var _all_res = ResourceLoader.list_directory(path)
	for res in _all_res:
		var _full_path = path + res
		var _res_instance = ResourceLoader.load(_full_path)
		_res_array.append(_res_instance)
	return _res_array

func populate_grid(array:Array):
	for i in array.size():
		var _card_inst = card.instantiate()
		_card_inst.set_data(array[i])
		grid.add_child(_card_inst)
