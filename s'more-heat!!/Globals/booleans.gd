extends Node

var seen_intro: bool = false
var asked_shopkeeper: bool = false
var number_good_items_collected: int = 0
var number_dubious_items_collected: int:
	get:
		return [mushroom, moldy_cheese, trash].count(true)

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

var good_ending_available = false
var secret_ending_available: bool:
	get:
		return number_dubious_items_collected == 3 and number_good_items_collected == 0

func _process(_float) -> void:
	number_good_items_collected = [stick, leaves, flowers, cinnamon, ginger, nutmeg, charcoal, dry_grass, egg_carton, cotton_sweater].count(true)
	var all_good_items_collected = (
		stick and leaves and flowers and cinnamon and ginger and nutmeg and charcoal and dry_grass and egg_carton and cotton_sweater
	)
	var any_bad_item = (
		mushroom or moldy_cheese or trash
	)
	good_ending_available = all_good_items_collected and not any_bad_item
	
