extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_nutmeg = $CanvasLayer/TextureRect
@onready var sweater = $CanvasLayer2/TextureRect
@onready var bottle_sfx = $AudioStreamPlayer2
@onready var sweater_sfx = $AudioStreamPlayer3

var current_line: int = 0
var dialogue: Array[String] = [
	"You arrive at the empty beach. You listen to the sound of the waves crashing on the shore.",
	"You see a river flowing into the ocean. There's also what seems to be a picnic area nearby. What will you do?\n[1] Follow the river upstream\n[2] Go to the picnic area\n[3] Return to campsite\n[4] Look around the area",
	"You see a river flowing into the ocean. There's also what seems to be a picnic area nearby. What will you do?\n\n[1] Follow the river upstream\n[2] Go to the picnic area\n[3] Return to campsite",
	"Where will you look around?\n\n[1] Dig around in the sand\n[2] Look around the water",
	"Where will you look around?\n\n[1] Dig around in the sand",
	"Where will you look around?\n\n[1] Look around the water",
	"You start to dig a hole into the sand. Maybe you'll find a dinosaur skeleton!",
	"Suddenly, your hands hit something hard!",
	"It's a box! You take it out of the hole. Upon taking a closer look at it, it seems to be locked.",
	"The key you found earlier might be able to open it. Try opening the box?\n\n[1] Yes\n[2] No",
	"You insert the key into the keyhole and turn it. With a click, the lid springs open! You look inside and see a jar full of nutmeg.",
	"You obtain a bottle of nutmeg!",
	"You decide to return the box back into the hole, covering it back up so no one can steal it.",
	"You splash around in the water, when you catch a glimpse of the moonlight being reflected on something.",
	"You walk closer and find a sweater inside a plastic bag. It still seems to be dry.",
	"You look around. 'No one still needs this, right?'",
	"Take the sweater?\n\n[1] Yes\n[2] No",
	"You take the sweater out of the plastic bag.",
	"'Sorry...' (not sorry).",
	"You obtain a cotton sweater!",
]

func _ready() -> void:
	show_current_line()
	item_nutmeg.modulate.a = 0.0
	sweater.modulate.a = 0.0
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
		if Input.is_action_just_pressed("Option_4"):
			handle_options(4)
	else:
		return

func handle_options(option: int) -> void:
	match current_line:
		1, 2:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/River/river_scene.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/PicnicArea/picnic_area.tscn")
				3:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				4:
					if current_line == 1:
						if Booleans.nutmeg:
							go_to_line(5)
						elif Booleans.cotton_sweater:
							go_to_line(4)
						else:
							go_to_line(3)
		3:
			if option == 1:
				go_to_line(6)
			elif option == 2:
				go_to_line(13)
		4:
			if option == 1:
				go_to_line(6)
		5: 
			if option == 1:
				go_to_line(13)
		9:
			if option == 1:
				go_to_line(10)
			if option == 2:
				go_to_line(12)
		16:
			if option == 1:
				go_to_line(17)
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
	if current_line in [1, 2, 3, 4, 5, 9, 16]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [11]:
		image_loading = true
		bottle_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_nutmeg, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [19]:
		image_loading = true
		sweater_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(sweater, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.nutmeg and Booleans.cotton_sweater:
				go_to_line(2)
			else:
				go_to_line(1)
		8:
			if Booleans.key:
				go_to_line(9)
			else:
				go_to_line(12)
		11:
			Booleans.nutmeg = true
			tween_image = create_tween()
			tween_image.tween_property(item_nutmeg, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.nutmeg and Booleans.cotton_sweater:
				go_to_line(2)
			else:
				go_to_line(1)
		12:
				go_to_line(1)
		19:
			Booleans.cotton_sweater = true
			tween_image = create_tween()
			tween_image.tween_property(sweater, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.cotton_sweater and Booleans.nutmeg:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
