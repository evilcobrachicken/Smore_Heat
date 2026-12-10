extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var feesh = $CanvasLayer/TextureRect
@onready var splash = $AudioStreamPlayer2

var current_line: int = 0
var dialogue: Array[String] = [
	"You stop to look at the river and listen to the sound of rushing water.",
	"There's a fishing rod! There's also a shop nearby. What will you do?\n[1] Go to the field\n[2] Follow the river downstream to the beach\n[3] Go into the shop\n[4] Return to campsite\n[5] Go fishing",
	"There's a fishing rod! There's also a shop nearby. What will you do?\n\n[1] Go to the field\n[2] Follow the river downstream to the beach\n[3] Go into the shop\n[4] Return to campsite",
	"You take the fishing rod and cast the line into the river.",
	"You wait around for a while when you suddenly feel a tug on your line!",
	"Quickly, you start reeling the line in.",
	"After a fierce battle, you pull a fish out of the water!",
	"Take the fish with you?\n\n[1] Yes\n [2] No",
	"You obtain a fish!",
	"You decide to release the fish. 'Bye!' It flops back into the water with a splash.",
]

func _ready() -> void:
	show_current_line()
	feesh.modulate.a = 0.0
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
		if Input.is_action_just_pressed("Option_5"):
			handle_options(5)
	else:
		return

func handle_options(option: int) -> void:
	match current_line:
		1, 2:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Field/field_scene.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Beach/beach_scene.tscn")
				3:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Shop/shop_scene.tscn")
				4:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				5:
					if current_line == 1:
							go_to_line(3)
		7:
			if option == 1:
				go_to_line(8)
			if option == 2:
				go_to_line(9)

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
	if current_line in [1, 2, 7]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [6]:
		splash.play()
	if current_line in [8]:
		image_loading = true
		tween_image = create_tween()
		tween_image.tween_property(feesh, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.fish:
				go_to_line(2)
			else:
				go_to_line(1)
		8:
			Booleans.fish = true
			tween_image = create_tween()
			tween_image.tween_property(feesh, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			go_to_line(2)
		9:
			go_to_line(1)
		_:
			go_to_line(current_line + 1)
