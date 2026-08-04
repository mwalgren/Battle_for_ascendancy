extends Resource
class_name EffectDefinition


@export_category("Display Info")
@export var id:String
@export var display_name:String
@export var icon:Texture
@export var description:String

@export_category("Display Data")
@export var base_dur:int = 0
@export var max_stacks:int = 1

@export_category("Strategy & Logic")
@export var logic:BaseEffectLogic
