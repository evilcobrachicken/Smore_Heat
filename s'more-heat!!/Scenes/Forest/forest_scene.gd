extends Control

var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween: Tween
@onready var textbox = $Label

var current_line: int = 0
var dialogue: Array[String] = [
	"What a big forest! Hopefully there will be materials I can use here.",
	"The trees sway gently in the wind. What will you do?\n\n[1] Go to the field\n[2] Explore further inside the forest\n[3] Return to campsite\n[4] Look around the area",
	"What will you do?\n\n[1] Go to the field\n[2] Explore further inside the forest\n[3] Return to campsite",
	"Where will you look around?\n\n[1] Look around the ground\n[2] Look around the trees",
	"Where will you look around?\n\n[1] Look around the ground",
	"Where will you look around?\n\n[1] Look around the trees",
	"You look around and find some sticks lying on the ground",
	"You obtained some sticks!",
	"You pick some leaves off of some trees.",
	"You obtained some leaves!"
]

func _ready() -> void:
	show_current_line()
	await FadeToBlack.fade_to_next_scene(0.5)

func _process(_float) -> void:
	if Input.is_action_just_pressed("next_line"):
		if is_instance_valid(tween) and tween.is_running():
			tween.kill()
			textbox.visible_ratio = 1.0
		else:
			advance_dialogue()
	if Input.is_action_just_pressed("Option_1"):
		if is_line_option_selection:
			handle_options(1)
		else:
			return
	if Input.is_action_just_pressed("Option_2"):
		if is_line_option_selection:
			handle_options(2)
	if Input.is_action_just_pressed("Option_3"):
		if is_line_option_selection:
			handle_options(3)
	if Input.is_action_just_pressed("Option_4"):
		if is_line_option_selection:
			handle_options(4)

func handle_options(option: int) -> void:
	match current_line:
		1, 2:
			match option:
				1:
					pass
				2:
					pass #change scene
				3:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				4:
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
				go_to_line(8)
		4:
			if option == 1:
				go_to_line(6)
		5: 
			if option == 1:
				go_to_line(8)

func go_to_line(line_index):
	current_line = line_index
	show_current_line()

func show_current_line():
	if current_line < dialogue.size():
		textbox.text = dialogue[current_line]
		textbox.visible_ratio = 0.0
		tween = create_tween()
		var typing_duration = dialogue[current_line].length() * 0.03
		tween.tween_property(textbox, "visible_ratio", 1.0, typing_duration)
	if current_line in [1, 2, 3, 4, 5]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		7:
			Booleans.stick = true
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		9:
			Booleans.leaves = true
			if Booleans.stick and Booleans.leaves:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
