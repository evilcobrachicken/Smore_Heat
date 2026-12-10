extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var cheese = $CanvasLayer/TextureRect
@onready var cheese_sfx = $AudioStreamPlayer2

var current_line: int = 0
var dialogue: Array[String] = [
	"You come across a picnic area. There are wooden tables placed around the area.",
	"Being in a picnic area reminds you of the s'mores waiting for you back at your campsite. Your stomach rumbles. What will you do?\n\n[1] Go back to the beach\n[2] Return to campsite\n[3] Look around the area",
	"Being in a picnic area reminds you of the s'mores waiting for you back at your campsite. Your stomach rumbles. What will you do?\n\n[1] Go back to the beach\n[2] Return to campsite",
	"Being in a picnic area reminds you of the s'mores waiting for you back at your campsite. Your stomach rumbles. What will you do?\n\n[1] Go back to the beach\n[2] Return to campsite\n[3] Go for a walk",
	"Where will you look around?\n\n[1] Check out the abandoned picnic basket",
	"You inspect the basket. It looks like it's been there for a long while. Someone forgot to take this back with them.",
	"You open the basket. Inside, there's a piece of moldy cheese.",
	"Take the piece of moldy cheese?\n\n[1] Yes\n[2] No",
	"Are you sure you want to take the piece of moldy cheese? ('I'll get sick if I eat this!')\n\n[1] Yes!!\n[2] No",
	"Using two fingers, you lift the moldy cheese out of the basket. There's more mold than cheese.",
	"You obtain some moldy cheese!",
	"Going on a walk will lock you out of all the other areas. Make sure you are done exploring before continuing!",
	"Go for a walk?\n\n[1] Yes\n[2] No",
	"You feel like there's something waiting for you around the picnic area..."
]

func _ready() -> void:
	show_current_line()
	cheese.modulate.a = 0.0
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
		1, 2, 3:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Beach/beach_scene.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				3:
					if current_line == 1:
						go_to_line(4)
					if current_line == 3:
						go_to_line(11)
		4:
			if option == 1:
				go_to_line(5)
		7:
			if option == 1:
				go_to_line(8)
			if option == 2:
				go_to_line(1)
		8:
			if option == 1:
				go_to_line(9)
			if option == 2:
				go_to_line(1)
		12:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/Trail/trail_scene.tscn")
			if option == 2:
				go_to_line(3)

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
	if current_line in [1, 2, 3, 4, 7, 8, 12]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [10]:
		image_loading = true
		cheese_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(cheese, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.secret_ending_available:
				go_to_line(3)
			elif Booleans.moldy_cheese:
				go_to_line(2)
			else:
				go_to_line(1)
		10:
			Booleans.moldy_cheese = true
			tween_image = create_tween()
			tween_image.tween_property(cheese, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.secret_ending_available:
				go_to_line(13)
			else:
				go_to_line(2)
		13:
			if Booleans.secret_ending_available:
				go_to_line(3)
			else:
				go_to_line(2)
		_:
			go_to_line(current_line + 1)
