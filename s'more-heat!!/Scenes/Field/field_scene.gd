extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_flower = $CanvasLayer/TextureRect
@onready var grass = $CanvasLayer2/TextureRect
@onready var flower_sfx = $AudioStreamPlayer2
@onready var grass_sfx = $AudioStreamPlayer3

var current_line: int = 0
var dialogue: Array[String] = [
	"The field seems to stretch on endlessly. You can feel the wind blowing in your face.",
	"You can hear the sound of a river nearby. In the distance, you can see a faint light coming from someone else's camp. What will you do?\n[1] Go to the river\n[2] Go to the camp\n[3] Return to campsite\n[4] Look around the area",
	"You can hear the sound of a river nearby. In the distance, you can see a faint light coming from someone else's camp. What will you do?\n[1] Go to the river\n[2] Go to the camp\n[3] Return to campsite",
	"Where will you look around?\n\n[1] Look around the tall grass\n[2] Look around the meadow",
	"Where will you look around?\n\n[1] Look around the tall grass",
	"Where will you look around?\n\n[1] Look around the meadow",
	"You check around the tall grass. You find a few strands of dried-up grass.",
	"Pick up the dry grass?\n\n[1] Yes\n [2] No",
	"You obtain some dry grass!",
	"You see flowers growing all across the meadow.",
	"Pick some flowers?\n\n[1] Yes\n [2] No",
	"You feel bad ripping the flowers from their natural habitat, but it's for the sake of your s'mores!",
	"You obtain some flowers!",
]

func _ready() -> void:
	show_current_line()
	item_flower.modulate.a = 0.0
	grass.modulate.a = 0.0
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
					get_tree().change_scene_to_file("res://Scenes/StrangersCamp/strangers_camp.tscn")
				3:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				4:
					if current_line == 1:
						if Booleans.dry_grass:
							go_to_line(5)
						elif Booleans.flowers:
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
	if current_line in [1, 2, 3, 4, 5, 7, 10]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [8]:
		image_loading = true
		grass_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(grass, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [12]:
		image_loading = true
		flower_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_flower, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.dry_grass and Booleans.flowers:
				go_to_line(2)
			else:
				go_to_line(1)
		8:
			Booleans.dry_grass = true
			tween_image = create_tween()
			tween_image.tween_property(grass, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.dry_grass and Booleans.flowers:
				go_to_line(2)
			else:
				go_to_line(1)
		12:
			Booleans.flowers = true
			tween_image = create_tween()
			tween_image.tween_property(item_flower, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.dry_grass and Booleans.flowers:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
