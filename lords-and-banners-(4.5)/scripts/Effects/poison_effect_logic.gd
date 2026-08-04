extends BaseEffectLogic
class_name PoisonEffectLogic

@export var damage_per_stack:int = 1
 

func On_apply(instance, game):
	var dmg = instance.stacks
	game.deal_damage(instance.target, dmg)

func On_turn_end(instance, game):
	if !instance.target:return
	
	var dmg = damage_per_stack * instance.stacks
	game.deal_damage(instance.target, dmg)
	
	if instance.stacks_remaining > 0:
		instance.stacks_remaining -= 1
		if instance.stacks_remaining <= 0: 
			game.effect_system.remove_effect(instance)
