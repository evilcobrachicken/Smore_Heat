extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_key = $CanvasLayer/TextureRect
@onready var shroom = $CanvasLayer2/TextureRect
@onready var key_sfx = $AudioStreamPlayer2
@onready var mushroom_sfx = $AudioStreamPlayer3

var current_line: int = 0
var dialogue: Array[String] = [
	"You arrive in the darkest part of the forest.",
	"'It's so dark here... I hope nothing tries to eat me.'",
	"You can barely see in front of you. What will you do?\n\n[1] Return to forest\n[2] Return to campsite\n[3] Look around the area",
	"What will you do?\n\n[1] Return to forest\n[2] Return to campsite\n",
	"Where will you look around?\n\n[1] Look around the ground\n[2] Look around the trees",
	"Where will you look around?\n\n[1] Look around the ground",
	"Where will you look around?\n\n[1] Look around the trees",
	"You look around the base of the trees. There's a small mushroom.",
	"'This mushroom... is it even edible?' Pick up the mushroom?\n\n[1] Yes\n[2] No",
	"Are you sure you want to pick up the mushroom? (There's no way this is safe to eat!)\n\n[1] Yes!!\n[2] No",
	"You pluck the mushroom from the ground.",
	"'I hope I don't regret this...'",
	"You obtain a (probably not poisonous) mushroom!",
	"You shine your flashlight around the ground. You spot something shining on the ground!",
	"'It's a key! I wonder what this is used for?'",
	"Pick up the key?\n\n[1] Yes\n[2] No",
	"You obtain a key!",
	"You feel like there's something waiting for you around the picnic area..."
]

func _ready() -> void:
	show_current_line()
	item_key.modulate.a = 0.0
	shroom.modulate.a = 0.0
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
		2, 3:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Forest/forest_scene.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				3:
					if current_line == 2:
						if Booleans.mushroom:
							go_to_line(5)
						elif Booleans.key:
							go_to_line(6)
						else:
							go_to_line(4)
		4:
			if option == 1:
				go_to_line(13)
			elif option == 2:
				go_to_line(7)
		5:
			if option == 1:
				go_to_line(13)
		6: 
			if option == 1:
				go_to_line(7)
		8:
			if option == 1:
				go_to_line(9)
			elif option == 2:
				go_to_line(2)
		9:
			if option == 1:
				go_to_line(10)
			elif option == 2:
				go_to_line(2)
		15:
			if option == 1:
				go_to_line(16)
			elif option == 2:
				go_to_line(2)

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
	if current_line in [2, 3, 4, 5, 6, 8, 9, 15]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [12]:
		image_loading = true
		mushroom_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(shroom, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [16]:
		image_loading = true
		key_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_key, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		1:
			if Booleans.mushroom and Booleans.key:
				go_to_line(3)
			else:
				go_to_line(2)
		12:
			Booleans.mushroom = true
			tween_image = create_tween()
			tween_image.tween_property(shroom, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.number_dubious_items_collected == 3 and Booleans.number_good_items_collected == 0:
				go_to_line(17)
			elif Booleans.mushroom and Booleans.key:
				go_to_line(3)
			else:
				go_to_line(2)
		16:
			Booleans.key = true
			tween_image = create_tween()
			tween_image.tween_property(item_key, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.mushroom and Booleans.key:
				go_to_line(3)
			else:
				go_to_line(2)
		17:
			if Booleans.mushroom and Booleans.key:
				go_to_line(3)
			else:
				go_to_line(2)
		_:
			go_to_line(current_line + 1)
