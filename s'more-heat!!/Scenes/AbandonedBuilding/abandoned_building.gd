extends Control

var image_loading: bool = false
var checked_inside_building: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var barrel = $CanvasLayer/TextureRect
@onready var barrel_sfx = $AudioStreamPlayer2

var current_line: int = 0
var dialogue: Array[String] = [
	"You approach the empty building. It's covered in moss and vines.",
	"It seems like no one has used this building in a long time. What will you do?\n\n[1] Check the inside of the building\n[2] Check out the back of the building",
	"It seems like no one has used this building in a long time. What will you do?\n\n[1] Check out the back of the building",
	"It seems like no one has used this building in a long time. What will you do?\n\n[1] Return to campsite",
	"It seems like no one has used this building in a long time. What will you do?\n\n[1] Check the inside of the building\n[2] Return to campsite",
	"You gently push on the door. It opens easily.",
	"'Hello?' No one responds.",
	"You walk around the interior of the building. There's furniture covered in dust. You spy what used to be a kitchen and a bedroom.",
	"It seems like this used to be someone's house.",
	"You walk around to the back of the building. There's a steel barrel here.",
	"You open the cap and take a sniff. It smells strongly of oil. This will be perfect for lighting your campfire!",
	"You obtain a barrel of oil!",
]

func _ready() -> void:
	show_current_line()
	barrel.modulate.a = 0.0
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
	else:
		return

func handle_options(option: int) -> void:
	match current_line:
		1:
			if option == 1:
				go_to_line(5)
			if option == 2:
				go_to_line(9)
		2:
			if option == 1:
				go_to_line(9)
		3:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/CampfireDay/campfire_day.tscn")
		4: 
			if option == 1:
				go_to_line(5)
			if option == 2:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/CampfireDay/campfire_day.tscn")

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
	if current_line in [1, 2, 3, 4]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [11]:
		image_loading = true
		barrel_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(barrel, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		8:
			checked_inside_building = true
			if Booleans.oil_barrel:
				go_to_line(3)
			else:
				go_to_line(2)
		11:
			Booleans.oil_barrel = true
			tween_image = create_tween()
			tween_image.tween_property(barrel, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if checked_inside_building:
				go_to_line(3)
			else:
				go_to_line(4)
		_:
			go_to_line(current_line + 1)
