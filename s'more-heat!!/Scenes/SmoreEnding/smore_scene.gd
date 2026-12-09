extends Control

var on_input_timer: bool = false
var tween: Tween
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

func _ready() -> void:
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
	if Booleans.oil_barrel:
		on_input_timer = true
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
	elif Booleans.dog_poop:
		on_input_timer = true
		dubious_fire.visible = true
		textbox.text = "Fire level: ???"
		await FadeToBlack.fade_to_next_scene(0.5)
		await get_tree().create_timer(2.0).timeout
		on_input_timer = false
	else:
		on_input_timer = true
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
	#good ending
	if no_fire_good.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		no_fire_good.visible = false
		small_fire_good.visible = true
		textbox.text = "Fire level: 2"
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
		big_fire_good.visible = false
		giant_fire.visible = true
		textbox.text = "FIRE LEVEL: 11"
		await get_tree().create_timer(1.0).timeout
		big_textbox.visible_characters = 4
		big_textbox.text = "FIRE LEVEL: 11"
		await get_tree().create_timer(1.0).timeout
		big_textbox.visible_characters = 11
		await get_tree().create_timer(2.0).timeout
		big_textbox.visible_characters = 14
		await get_tree().create_timer(2.5).timeout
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
		await FadetoWhite.fade_to_black(2.0)
		giant_fire.visible = false
		goat_smore.visible = true
		big_textbox.visible = false
		textbox.text = "Congrats! You have created the GOAT s'more! You have achieved the good ending!"
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	#neutral ending
	if no_fire_neutral.visible:
		on_input_timer = true
		await FadeToBlack.fade_to_black(0.7)
		no_fire_neutral.visible = false
		small_fire_neutral.visible = true
		textbox.text = "Fire level: 2"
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
	if dubious_fire.visible:
		on_input_timer = true
		await FadetoWhite.fade_to_black(2.0)
		dubious_fire.visible = false
		dubious_smore.visible = true
		textbox.text = "You have created... pizza! With pineapples on it! (Congrats..?) You have achieved the secret ending!"
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)

func neutral_endings():
	on_input_timer = true
	if Booleans.number_dubious_items_collected >= 1:
		await FadetoWhite.fade_to_black(2.0)
		small_fire_neutral.visible = false
		med_fire_neutral.visible = false
		big_fire_neutral.visible = false
		ok_smore.visible = true
		textbox.text = "You created an okay s'more. You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 1:
		await FadetoWhite.fade_to_black(2.0)
		no_fire_neutral.visible = false
		sad_smore.visible = true
		textbox.text = "You created a sad s'more. You have achieved the bad ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 4:
		await FadetoWhite.fade_to_black(2.0)
		small_fire_neutral.visible = false
		ok_smore.visible = true
		textbox.text = "You created an okay s'more. You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 7:
		await FadetoWhite.fade_to_black(2.0)
		med_fire_neutral.visible = false
		nice_smore.visible = true
		textbox.text = "You created a nice s'more! You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
	elif Booleans.number_good_items_collected <= 10:
		await FadetoWhite.fade_to_black(2.0)
		big_fire_neutral.visible = false
		good_smore.visible = true
		textbox.text = "You created a good s'more! You have achieved a neutral ending."
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
