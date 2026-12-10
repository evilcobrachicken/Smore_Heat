extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_flashlight = $CanvasLayer/TextureRect
@onready var carton = $CanvasLayer2/TextureRect
@onready var trash_bag = $CanvasLayer3/TextureRect
@onready var flashlight_sfx = $AudioStreamPlayer2
@onready var carton_sfx = $AudioStreamPlayer3
@onready var trash_sfx = $AudioStreamPlayer4

var current_line: int = 0
var dialogue: Array[String] = [
	"You venture inside the trash pile. 'Hope I don't regret this...'",
	"The allure of the treasure hidden in the trash draws you in. What will you do?\n\n[1] Go back to the stranger's camp\n[2] Return to campsite\n[3] Look around the area",
	"The allure of the treasure hidden in the trash draws you in. What will you do?\n\n[1] Go back to the stranger's camp\n[2] Return to campsite",
	"What will you do?\n\n[1] Look around for anything valuable\n[2] Check out the recycling area\n[3] Follow where the stench of the trash is the strongest",
	"What will you do?\n\n[1] Look around for anything valuable\n[2] Check out the recycling area",
	"What will you do?\n\n[1] Look around for anything valuable\n[2] Follow where the stench of the trash is the strongest",
	"What will you do?\n\n[1] Check out the recycling area\n[2] Follow where the stench of the trash is the strongest",
	"What will you do?\n\n[1] Look around for anything valuable",
	"What will you do?\n\n[1] Check out the recycling area",
	"What will you do?\n\n[1] Follow where the stench of the trash is the strongest",
	"You scour through the bags of trash in hopes of finding something priceless.",
	"Unfortunately, all you found was a flashlight. However, it might still be useful!",
	"Pick up the flashlight?\n\n[1] Yes\n [2] No",
	"You obtain a flashlight!",
	"The recycling area must have materials that are good for lighting your campfire! You come across a pile of cardboard.",
	"However, luck must not be on your side; as all of the cardboard is wet and soggy. Fortunately, you spy a dry egg carton on the side.",
	"Pick up the egg carton?\n\n[1] Yes\n [2] No",
	"You obtain an egg carton!",
	"'Blegh... It stinks here!' You plug your nose as you follow the odor.",
	"You find a trash bag. You swear you can see the foul stench coming off of it.",
	"You eye the flies swarming around the item. Pick up the trash bag?\n\n[1] Yes\n[2] No",
	"Are you sure you want to pick up the trash bag? ('I'm going to regret this so much...')\n\n[1] Yes!!\n[2] No",
	"You pick up the trash bag. It's sticky and slimy.",
	"'I need to wash my hands after this. And take a nice, long shower.'",
	"You obtain some stinky trash!",
	"You feel like there's something waiting for you around the picnic area..."
]

func _ready() -> void:
	show_current_line()
	item_flashlight.modulate.a = 0.0
	carton.modulate.a = 0.0
	trash_bag.modulate.a = 0.0
	await FadeToBlack.fade_to_next_scene(0.5)

func _process(_float) -> void:
	var is_typing: bool = is_instance_valid(tween_text) and tween_text.is_running()
	if Input.is_action_just_pressed("next_line"):
		if is_typing:
			tween_text.kill()
			textbox.visible_ratio = 1.0
		else:
			advance_dialogue()
	if is_line_option_selection and not is_typing:
		if Input.is_action_just_pressed("Option_1"):
			handle_options(1)
		if Input.is_action_just_pressed("Option_2"):
			handle_options(2)
		if Input.is_action_just_pressed("Option_3"):
			handle_options(3)
	else:
		return

func handle_options(option: int) -> void:
	match current_line:
		1, 2:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/StrangersCamp/strangers_camp.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				3:
					if current_line == 1:
						if Booleans.flashlight and Booleans.egg_carton:
							go_to_line(9)
						elif Booleans.flashlight and Booleans.trash:
							go_to_line(8)
						elif Booleans.egg_carton and Booleans.trash:
							go_to_line(7)
						elif Booleans.flashlight:
							go_to_line(6)
						elif Booleans.egg_carton:
							go_to_line(5)
						elif Booleans.trash:
							go_to_line(4)
						else:
							go_to_line(3)
		3:
			if option == 1:
				go_to_line(10)
			elif option == 2:
				go_to_line(14)
			elif option == 3:
				go_to_line(18)
		4:
			if option == 1:
				go_to_line(10)
			elif option == 2:
				go_to_line(14)
		5: 
			if option == 1:
				go_to_line(10)
			elif option == 2:
				go_to_line(18)
		6:
			if option == 1:
				go_to_line(14)
			elif option == 2:
				go_to_line(18)
		7:
			if option == 1:
				go_to_line(10)
		8:
			if option == 1:
				go_to_line(14)
		9:
			if option == 1:
				go_to_line(18)
		12:
			if option == 1:
				go_to_line(13)
			if option == 2:
				go_to_line(1)
		16:
			if option == 1:
				go_to_line(17)
			if option == 2:
				go_to_line(1)
		20:
			if option == 1:
				go_to_line(21)
			if option == 2:
				go_to_line(1)
		21:
			if option == 1:
				go_to_line(22)
			if option == 2:
				go_to_line(1)

func go_to_line(line_index):
	current_line = line_index
	show_current_line()

func show_current_line():
	if current_line < dialogue.size():
		textbox.text = dialogue[current_line]
		textbox.visible_ratio = 0.0
		tween_text = create_tween()
		var typing_duration = dialogue[current_line].length() * 0.03
		tween_text.tween_property(textbox, "visible_ratio", 1.0, typing_duration)
	if current_line in [1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 16, 20, 21]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [13]:
		image_loading = true
		flashlight_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_flashlight, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [17]:
		image_loading = true
		carton_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(carton, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [24]:
		image_loading = true
		trash_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(trash_bag, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.flashlight and Booleans.egg_carton and Booleans.trash:
				go_to_line(2)
			else:
				go_to_line(1)
		13:
			Booleans.flashlight = true
			tween_image = create_tween()
			tween_image.tween_property(item_flashlight, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.trash and Booleans.egg_carton:
				go_to_line(2)
			else:
				go_to_line(1)
		17:
			Booleans.egg_carton = true
			tween_image = create_tween()
			tween_image.tween_property(carton, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.flashlight and Booleans.trash:
				go_to_line(2)
			else:
				go_to_line(1)
		24:
			Booleans.trash = true
			tween_image = create_tween()
			tween_image.tween_property(trash_bag, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.number_dubious_items_collected == 3 and Booleans.number_good_items_collected == 0:
				go_to_line(25)
			elif Booleans.flashlight and Booleans.egg_carton:
				go_to_line(2)
			else:
				go_to_line(1)
		25:
			if Booleans.flashlight and Booleans.egg_carton:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
