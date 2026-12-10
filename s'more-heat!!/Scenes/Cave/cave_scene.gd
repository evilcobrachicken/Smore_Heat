extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var coin = $CanvasLayer/TextureRect
@onready var coin_sfx = $AudioStreamPlayer2

var current_line: int = 0
var dialogue: Array[String] = [
	"You go inside the cave. Your footsteps echo around the cave.",
	"You can hear water dripping from the ceiling. What will you do?\n\n[1] Return to forest\n[2] Return to campsite\n[3] Look around the cave",
	"You can hear water dripping from the ceiling. What will you do?\n\n[1] Return to forest\n[2] Return to campsite",
	"You slowly walk deeper into the cave. Suddenly, the light from your flashlight catches on something shiny!",
	"You walk closer to inspect the item. It's an old coin!",
	"'Maybe this could sell for something! It’s not like anyone needs this, right?'",
	"Pick up the old coin?\n\n[1] Yes\n[2] No",
	"You obtain an old coin!"
]

func _ready() -> void:
	show_current_line()
	coin.modulate.a = 0.0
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
					get_tree().change_scene_to_file("res://Scenes/Forest/forest_scene.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				3:
					if current_line == 1:
						if Booleans.old_coin:
							go_to_line(2)
						else:
							go_to_line(3)
		6:
			if option == 1:
				go_to_line(7)
			elif option == 2:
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
	if current_line in [1, 2, 6]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [7]:
		image_loading = true
		coin_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(coin, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.old_coin:
				go_to_line(2)
			else:
				go_to_line(1)
		7:
			Booleans.old_coin = true
			tween_image = create_tween()
			tween_image.tween_property(coin, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			go_to_line(2)
		_:
			go_to_line(current_line + 1)
