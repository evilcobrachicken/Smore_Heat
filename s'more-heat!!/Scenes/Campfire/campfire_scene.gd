extends Control

var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween: Tween
@onready var textbox = $Label

var current_line: int = 0
var dialogue: Array[String] = [
	"'What a nice night it is out here... It's the perfect weather to go camping!'",
	"'Hanging out in nature, relaxing by the fire, looking up at the stars...'",
	"'It's the best! But the my favorite part is...'",
	"'Making s'mores!'",
	"'...'",
	"'I forgot the rest of my matches at home.'",
	"'I guess I'll have to find materials to keep this fire going.'",
	"'The bigger the fire, the better!'",
	"'I'll look around the area and see if I can find anything.'",
	"You look around. You see a forest to the east and a field to the west. You can also hear the sound of the beach. Where will you go?\n\n[1] Go into the forest\n[2] Go into the field\n[3] Go to the beach",
	"You realize that with all the time you spent searching around, the sun is about to rise. What will you do?\n\n[1] Wait until morning\n[2] Keep exploring",
	"Waiting until morning will lock you out of all the other areas. Make sure you are done exploring before continuing!",
	"Wait until morning?\n\n[1] Yes\n[2] No"
]

func _ready() -> void:
	if Booleans.good_ending_available:
		current_line = 10
	elif Booleans.seen_intro:
		current_line = 9
	else:
		current_line = 0
		Booleans.seen_intro = true
	show_current_line()
	await FadeToBlack.fade_to_next_scene(0.5)

func _process(_float) -> void:
	var is_typing: bool = is_instance_valid(tween) and tween.is_running()
	if Input.is_action_just_pressed("next_line"):
		if is_typing:
			tween.kill()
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

func go_to_line(line_index):
	current_line = line_index
	show_current_line()

func handle_options(option: int) -> void:
	match current_line:
		9:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/Forest/forest_scene.tscn")
			if option == 2:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/Field/field_scene.tscn")
			if option == 3:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/Beach/beach_scene.tscn")
		10:
			if option == 1:
				go_to_line(11)
			if option == 2:
				go_to_line(9)
		12:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				# change to campfire: morning
			if option == 2:
				go_to_line(10)

func show_current_line():
	if current_line < dialogue.size():
		textbox.text = dialogue[current_line]
		textbox.visible_ratio = 0.0
		tween = create_tween()
		var typing_duration = dialogue[current_line].length() * 0.03
		tween.tween_property(textbox, "visible_ratio", 1.0, typing_duration)
	if current_line in [9, 10, 12]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		_:
			go_to_line(current_line + 1)
