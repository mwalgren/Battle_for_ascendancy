extends Resource
class_name CardData



#------------------------------------
@export_category("ID's & INFO")
@export var card_id:String
@export var faction:String
@export var tags:Array
@export var card_name:String
@export var card_descrip:String
@export var rarity:String


#------------------------------------
@export_category("Health & Armor")
@export var max_health:int
@export var armor:int 


#------------------------------------
@export_category("Damage & Effects")
@export var base_dmg:int
@export var status_effects:Array[CardEffectData]
@export var target_type:String


#------------------------------------
@export_category("Cost")
@export var cost:int


#------------------------------------
@export_category("Art")
@export var card_art:Texture
