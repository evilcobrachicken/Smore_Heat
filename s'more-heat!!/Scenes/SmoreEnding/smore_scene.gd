extends Control

var on_input_timer: bool = false
var tween: Tween
@onready var throw_materials_night = $ThrowMaterialsN
@onready var throw_materials_day = $ThrowMaterialsD
@onready var item_stick = $ItemStick
@onready var item_leaf = $ItemLeaf
@onready var item_flower = $ItemFlower
@onready var item_cinnamon = $ItemCinnamon
@onready var item_ginger = $ItemGinger
@onready var item_nutmeg = $ItemNutmeg
@onready var item_charcoal = $ItemCharcoal
@onready var item_grass = $ItemGrass
@onready var item_egg = $ItemEgg
@onready var item_sweater = $ItemSweater
@onready var item_oil = $ItemOil
@onready var item_mushroom = $ItemMushroom
@onready var item_cheese = $ItemCheese
@onready var item_trash = $ItemTrash
@onready var item_poop = $ItemPoop
@onready var no_fire_neutral = $NoFireN
@onready var small_fire_neutral = $SmallFireN
@onready var med_fire_neutral = $MediumFireN
@onready var big_fire_neutral = $BigFireN
@onready var no_fire_good = $NoFireD
@onready var small_fire_good = $SmallFireD
@onready var med_fire_good = $MediumFireD
@onready var big_fire_good = $BigFireD
@onready var giant_fire = $GiantFire
@onready var dubious_fire = $DubiousFire
@onready var sad_smore = $SadSmore
@onready var ok_smore = $OkSmore
@onready var nice_smore = $NiceSmore
@onready var good_smore = $GoodSmore
@onready var goat_smore = $GOATSmore
@onready var dubious_smore = $DubiousSmore
@onready var textbox = $Label
@onready var big_textbox = $CanvasLayer/Label
@onready var wind_sfx = $AudioStreamPlayer
@onready var small_fire_sfx = $AudioStreamPlayer2
@onready var big_fire_sfx = $AudioStreamPlayer3
@onready var boom = $AudioStreamPlayer4
@onready var tension = $AudioStreamPlayer5
@onready var tada = $AudioStreamPlayer6

func _ready() -> void:
	throw_materials_night.visible = false
	throw_materials_day.visible = false
	no_fire_neutral.visible = false
	small_fire_neutral.visible = false
	med_fire_neutral.visible = false
	big_fire_neutral.visible = false
	no_fire_good.visible = false
	small_fire_good.visible = false
	med_fire_good.visible = false
	big_fire_good.visible = false
	giant_fire.visible = false
	dubious_fire.visible = false
	sad_smore.visible = false
	ok_smore.visible = false
	nice_smore.visible = false
	good_smore.visible = false
	goat_smore.visible = false
	dubious_smore.visible = false
	item_stick.visible = false
	item_leaf.visible = false
	item_flower.visible = false
	item_cinnamon.visible = false
	item_ginger.visible = false
	item_nutmeg.visible = false
	item_charcoal.visible = false
	item_grass.visible = false
	item_egg.visible = false
	item_sweater.visible = false
	item_oil.visible = false
	item_mushroom.visible = false
	item_cheese.visible = false
	item_trash.visible = false
	item_poop.visible = false
	
	if Booleans.stick:
		item_stick.visible = true
	if Booleans.leaves:
		item_leaf.visible = true
	if Booleans.flowers:
		item_flower.visible = true
	if Booleans.cinnamon:
		item_cinnamon.visible = true
	if Booleans.ginger:
		item_ginger.visible = true
	if Booleans.nutmeg:
		item_nutmeg.visible = true
	if Booleans.charcoal:
		item_charcoal.visible = true
	if Booleans.dry_grass:
		item_grass.visible = true
	if Booleans.egg_carton:
		item_egg.visible = true
	if Booleans.cotton_sweater:
		item_sweater.visible = true
	if Booleans.oil_barrel:
		item_oil.visible = true
	if Booleans.mushroom:
		item_mushroom.visible = true
	if Booleans.moldy_cheese:
		item_cheese.visible = true
	if Booleans.trash:
		item_trash.visible = true
	if Booleans.dog_poop:
		item_poop.visible = true
	
	on_input_timer = true
	textbox.text = "You throw the gathered materials into the campfire."
	if Booleans.oil_barrel:
		throw_materials_day.visible = true
	else:
		throw_materials_night.visible = true
	await FadeToBlack.fade_to_next_scene(0.5)
	await get_tree().create_timer(1.0).timeout
	on_input_timer = false

func _process(_float) -> void:
	if Input.is_action_just_pressed("next_line"):
		if on_input_timer:
			return
		elif no_fire_neutral.visible and Booleans.number_good_items_collected <= 1:
			neutral_endings()
		elif small_fire_neutral.visible and Booleans.number_good_items_collected <= 4:
			neutral_endings()
		elif med_fire_neutral.visible and Booleans.number_good_items_collected <= 7:
			neutral_endings()
		elif big_fire_neutral.visible and Booleans.number_good_items_collected <= 10:
			neutral_endings()
		else:
			change_image()
			
func change_image():
	if Booleans.oil_barrel and throw_materials_day.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		item_stick.visible = false
		item_leaf.visible = false
		item_flower.visible = false
		item_cinnamon.visible = false
		item_ginger.visible = false
		item_nutmeg.visible = false
		item_charcoal.visible = false
		item_grass.visible = false
		item_egg.visible = false
		item_sweater.visible = false
		item_oil.visible = false
		throw_materials_day.visible = false
		no_fire_good.visible = true
		textbox.text = "Fire level: 0"
		await FadeToBlack.fade_to_next_scene(0.5)
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 1"
		await get_tree().create_timer(1.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "Fire level: 1":
			textbox.text = "Fire level: 1\n\n\n\n\nPress [z] to continue"
	elif Booleans.dog_poop and throw_materials_night.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		item_mushroom.visible = false
		item_cheese.visible = false
		item_trash.visible = false
		item_poop.visible = false
		throw_materials_night.visible = false
		dubious_fire.visible = true
		textbox.text = "Fire level: ???"
		await FadeToBlack.fade_to_next_scene(0.5)
		await get_tree().create_timer(2.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "Fire level: ???":
			textbox.text = "Fire level: ???\n\n\n\n\nPress [z] to continue"
	elif throw_materials_night.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		item_stick.visible = false
		item_leaf.visible = false
		item_flower.visible = false
		item_cinnamon.visible = false
		item_ginger.visible = false
		item_nutmeg.visible = false
		item_charcoal.visible = false
		item_grass.visible = false
		item_egg.visible = false
		item_sweater.visible = false
		item_mushroom.visible = false
		item_cheese.visible = false
		item_trash.visible = false
		throw_materials_night.visible = false
		no_fire_neutral.visible = true
		textbox.text = "Fire level: 0"
		await FadeToBlack.fade_to_next_scene(0.5)
		if Booleans.number_good_items_collected == 0:
			await get_tree().create_timer(1.0).timeout
			on_input_timer = false
			await get_tree().create_timer(2.0).timeout
			if textbox.text == "Fire level: 0":
				textbox.text = "Fire level: 0\n\n\n\n\nPress [z] to continue"
		elif Booleans.number_good_items_collected >= 1:
			await get_tree().create_timer(1.0).timeout
			textbox.text = "Fire level: 1"
			await get_tree().create_timer(1.0).timeout
			on_input_timer = false
			await get_tree().create_timer(3.0).timeout
			if textbox.text == "Fire level: 1":
				textbox.text = "Fire level: 1\n\n\n\n\nPress [z] to continue"
	#good ending
	elif no_fire_good.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		no_fire_good.visible = false
		small_fire_good.visible = true
		textbox.text = "Fire level: 2"
		small_fire_sfx.play()
		await FadeToBlack.fade_to_next_scene(0.7)
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 3"
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 4"
		await get_tree().create_timer(1.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "Fire level: 4":
			textbox.text = "Fire level: 4\n\n\n\n\nPress [z] to continue"
	elif small_fire_good.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		small_fire_good.visible = false
		med_fire_good.visible = true
		textbox.text = "Fire level: 5"
		await FadeToBlack.fade_to_next_scene(0.7)
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 6"
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 7"
		await get_tree().create_timer(1.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "Fire level: 7":
			textbox.text = "Fire level: 7\n\n\n\n\nPress [z] to continue"
	elif med_fire_good.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		med_fire_good.visible = false
		big_fire_good.visible = true
		textbox.text = "Fire level: 8"
		await FadeToBlack.fade_to_next_scene(0.7)
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 9"
		await get_tree().create_timer(1.0).timeout
		textbox.text = "Fire level: 10"
		await get_tree().create_timer(1.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "Fire level: 10":
			textbox.text = "Fire level: 10\n\n\n\n\nPress [z] to continue"
	elif big_fire_good.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		wind_sfx.stop()
		small_fire_sfx.stop()
		big_fire_good.visible = false
		giant_fire.visible = true
		textbox.text = "FIRE LEVEL: 11"
		await get_tree().create_timer(1.0).timeout
		big_textbox.visible_characters = 4
		big_textbox.text = "FIRE LEVEL: 11"
		boom.play()
		await get_tree().create_timer(1.0).timeout
		big_textbox.visible_characters = 11
		boom.play()
		await get_tree().create_timer(2.0).timeout
		big_textbox.visible_characters = 14
		boom.play()
		await get_tree().create_timer(2.5).timeout 
		wind_sfx.play()
		big_fire_sfx.play()
		tween = create_tween()
		tween.tween_property($CanvasLayer/Label, "modulate:a", 0.0, 1.5)
		await FadeToBlack.fade_to_next_scene(1.5)
		await get_tree().create_timer(2.0).timeout
		on_input_timer = false
		await get_tree().create_timer(3.0).timeout
		if textbox.text == "FIRE LEVEL: 11":
			textbox.text = "FIRE LEVEL: 11\n\n\n\n\nPress [z] to continue"
	elif giant_fire.visible:
		on_input_timer = true
		wind_sfx.stop()
		big_fire_sfx.stop()
		tension.play()
		await FadetoWhite.fade_to_black(2.0)
		giant_fire.visible = false
		goat_smore.visible = true
		throw_materials_day.visible = true
		big_textbox.visible = false
		textbox.text = "Congrats! You have created the GOAT s'more! You have achieved the good ending!"
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)
	#neutral ending
	elif no_fire_neutral.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		no_fire_neutral.visible = false
		small_fire_neutral.visible = true
		textbox.text = "Fire level: 2"
		small_fire_sfx.play()
		await FadeToBlack.fade_to_next_scene(0.7)
		if Booleans.number_good_items_collected >= 3:
			await get_tree().create_timer(1.0).timeout
			textbox.text = "Fire level: 3"
			await get_tree().create_timer(1.0).timeout
			
			if Booleans.number_good_items_collected >= 4:
				await get_tree().create_timer(1.0).timeout
				textbox.text = "Fire level: 4"
				await get_tree().create_timer(1.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 4":
					textbox.text = "Fire level: 4\n\n\n\n\nPress [z] to continue"
			else:
				await get_tree().create_timer(2.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 3":
					textbox.text = "Fire level: 3\n\n\n\n\nPress [z] to continue"
		else:
			await get_tree().create_timer(2.0).timeout
			on_input_timer = false
			await get_tree().create_timer(3.0).timeout
			if textbox.text == "Fire level: 2":
				textbox.text = "Fire level: 2\n\n\n\n\nPress [z] to continue"
	elif small_fire_neutral.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		small_fire_neutral.visible = false
		med_fire_neutral.visible = true
		textbox.text = "Fire level: 5"
		await FadeToBlack.fade_to_next_scene(0.7)
		if Booleans.number_good_items_collected >= 6:
			await get_tree().create_timer(1.0).timeout
			textbox.text = "Fire level: 6"
			await get_tree().create_timer(1.0).timeout
			
			if Booleans.number_good_items_collected >= 7:
				await get_tree().create_timer(1.0).timeout
				textbox.text = "Fire level: 7"
				await get_tree().create_timer(1.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 7":
					textbox.text = "Fire level: 7\n\n\n\n\nPress [z] to continue"
			else:
				await get_tree().create_timer(2.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 6":
					textbox.text = "Fire level: 6\n\n\n\n\nPress [z] to continue"
		else:
			await get_tree().create_timer(2.0).timeout
			on_input_timer = false
			await get_tree().create_timer(3.0).timeout
			if textbox.text == "Fire level: 5":
				textbox.text = "Fire level: 5\n\n\n\n\nPress [z] to continue"
	elif med_fire_neutral.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		med_fire_neutral.visible = false
		big_fire_neutral.visible = true
		textbox.text = "Fire level: 8"
		await FadeToBlack.fade_to_next_scene(0.7)
		if Booleans.number_good_items_collected >= 9:
			await get_tree().create_timer(1.0).timeout
			textbox.text = "Fire level: 9"
			await get_tree().create_timer(1.0).timeout
			
			if Booleans.number_good_items_collected == 10:
				await get_tree().create_timer(1.0).timeout
				textbox.text = "Fire level: 10"
				await get_tree().create_timer(1.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 10":
					textbox.text = "Fire level: 10\n\n\n\n\nPress [z] to continue"
			else:
				await get_tree().create_timer(2.0).timeout
				on_input_timer = false
				await get_tree().create_timer(3.0).timeout
				if textbox.text == "Fire level: 9":
					textbox.text = "Fire level: 9\n\n\n\n\nPress [z] to continue"
		else:
			await get_tree().create_timer(2.0).timeout
			on_input_timer = false
			await get_tree().create_timer(3.0).timeout
			if textbox.text == "Fire level: 8":
				textbox.text = "Fire level: 8\n\n\n\n\nPress [z] to continue"
	#secret ending
	elif dubious_fire.visible:
		on_input_timer = true
		wind_sfx.stop()
		tension.play()
		await FadetoWhite.fade_to_black(2.0)
		dubious_fire.visible = false
		dubious_smore.visible = true
		throw_materials_night.visible = true
		textbox.text = "You have created... pizza! With pineapples on it! (Congrats..?) You have achieved the secret ending!"
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)

func neutral_endings():
	on_input_timer = true
	wind_sfx.stop()
	if not no_fire_neutral.visible:
		small_fire_sfx.stop()
	tension.play()
	await FadetoWhite.fade_to_black(2.0)
	throw_materials_night.visible = true
	if Booleans.number_good_items_collected <= 1:
		no_fire_neutral.visible = false
		sad_smore.visible = true
		textbox.text = "You created a sad s'more. You have achieved the bad ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_dubious_items_collected >= 1:
		no_fire_neutral.visible = false
		small_fire_neutral.visible = false
		med_fire_neutral.visible = false
		big_fire_neutral.visible = false
		ok_smore.visible = true
		textbox.text = "You created an okay s'more. You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 4:
		small_fire_neutral.visible = false
		ok_smore.visible = true
		textbox.text = "You created an okay s'more. You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 7:
		med_fire_neutral.visible = false
		nice_smore.visible = true
		textbox.text = "You created a nice s'more! You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 10:
		big_fire_neutral.visible = false
		good_smore.visible = true
		textbox.text = "You created a good s'more! You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		tada.play()
		await FadetoWhite.fade_to_next_scene(2.0)
