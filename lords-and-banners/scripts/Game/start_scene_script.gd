extends Control


@export var btn:Button


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Game/Class_Selection/class_selection_scene.tscn")
	
