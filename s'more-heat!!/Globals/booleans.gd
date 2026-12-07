extends Node

var seen_intro: bool = false
var asked_shopkeeper: bool = false

#good items
var stick: bool = false
var leaves: bool = false
var flowers: bool = false
var cinnamon: bool = false
var ginger: bool = false
var nutmeg: bool = false
var charcoal: bool = false
var dry_grass: bool = false
var egg_carton: bool = false
var cotton_sweater: bool = false

var oil_barrel: bool = false

#dubious items
var mushroom: bool = false
var moldy_cheese: bool = false
var trash: bool = false

var dog_poop: bool = false

#unlock items
var flashlight: bool = false
var key: bool = false
var old_coin: bool = false
var fish: bool = false

var good_ending = false
var secret_ending = false

func _process(_float) -> void:
	if stick and leaves and flowers and cinnamon and ginger and nutmeg and charcoal and dry_grass and egg_carton and cotton_sweater and not mushroom and not moldy_cheese and not trash:
		good_ending = true
	if not stick and not leaves and not flowers and not cinnamon and not ginger and not nutmeg and not charcoal and not dry_grass and not egg_carton and not cotton_sweater and mushroom and moldy_cheese and trash:
		secret_ending = true
