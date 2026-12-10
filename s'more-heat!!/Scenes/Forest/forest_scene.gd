extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var branch = $CanvasLayer1/TextureRect
@onready var leaf = $CanvasLayer2/TextureRect
@onready var stick_sfx = $AudioStreamPlayer2
@onready var leaf_sfx = $AudioStreamPlayer3
@onready var flashlight_sfx = $AudioStreamPlayer4

var current_line: int = 0
var dialogue: Array[String] = [
	"'What a big forest... Hopefully there will be materials I can use here.'",
	"The inside of the forest seems to grows darker. What will you do?\n\n[1] Explore further inside the forest\n[2] Return to campsite\n[3] Look around the area",
	"The inside of the forest seems to grows darker. What will you do?\n\n[1] Explore further inside the forest\n[2] Return to campsite",
	"Where will you look around?\n\n[1] Look around the ground\n[2] Look around the trees",
	"Where will you look around?\n\n[1] Look around the ground",
	"Where will you look around?\n\n[1] Look around the trees",
	"You look around and find some sticks lying on the ground.",
	"Pick up the sticks?\n\n[1] Yes\n [2] No",
	"You obtain some sticks!",
	"You see some leaves hanging off some low branches.",
	"Pick some leaves?\n\n[1] Yes\n [2] No",
	"You pick a few leaves off of some of the trees.",
	"You obtain some leaves!",
	"'It's too dark to see anything up ahead... If only I had some source of light...'",
	"You turn on the flashlight. A bright beam of light illuminates the path ahead.",
	"There's a path leading deeper into the forest. You notice a cave nearby as well. Where will you go?\n\n[1] Go deeper into the forest\n[2] Go into the cave\n[3] Decide not to explore any further"
]

func _ready() -> void:
	show_current_line()
	branch.modulate.a = 0.0
	leaf.modulate.a = 0.0
	await FadeToBlack.fade_to_next_scene(0.5)

func _process(_float) -> void:
	var is_typing: bool = is_instance_valid(tween_text) and tween_text.is_running()
	if image_loading:
		return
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
					if Booleans.flashlight:
						go_to_line(14)
					else:
						go_to_line(13)
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				3:
					if current_line == 1:
						if Booleans.stick:
							go_to_line(5)
						elif Booleans.leaves:
							go_to_line(4)
						else:
							go_to_line(3)
		3:
			if option == 1:
				go_to_line(6)
			elif option == 2:
				go_to_line(9)
		4:
			if option == 1:
				go_to_line(6)
		5: 
			if option == 1:
				go_to_line(9)
		7:
			if option == 1:
				go_to_line(8)
			if option == 2:
				go_to_line(1)
		10:
			if option == 1:
				go_to_line(11)
			if option == 2:
				go_to_line(1)
		15:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/DeepForest/deep_forest_scene.tscn")
			if option == 2:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/Cave/cave_scene.tscn")
			if option == 3:
				if Booleans.stick and Booleans.leaves:
					go_to_line(2)
				else:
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
	if current_line in [1, 2, 3, 4, 5, 7, 10, 15]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [8]:
		image_loading = true
		stick_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(branch, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [12]:
		image_loading = true
		leaf_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(leaf, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [14]:
		flashlight_sfx.play()

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		8:
			Booleans.stick = true
			tween_image = create_tween()
			tween_image.tween_property(branch, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		12:
			Booleans.leaves = true
			tween_image = create_tween()
			tween_image.tween_property(leaf, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		13:
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
