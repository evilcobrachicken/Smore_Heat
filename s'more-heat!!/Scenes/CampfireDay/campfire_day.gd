extends Control

var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween: Tween
@onready var textbox = $Label

var current_line: int = 0
var dialogue: Array[String] = [
	"You wait by the campfire until the sun has risen.",
	"'I should make my s'mores soon...' However, you notice something in the distance.",
	"With the daylight, you can make out the silhouette of a building.",
	"Your curiosity is piqued.\n\n[1] Go to the building",
	"Slowly but surely, you manage to roll the barrel of oil back to your campsite.",
	"With the last of your strength, you prop the barrel up next to your campfire.",
	"You wipe the sweat off your brow and smile. It seems like the time has come to finally make your s'mores.",
	"Use all of your collected materials to make s'mores?\n\n[1] Yes\n[2] Yes!!\n[3] YEEEES!!!!!!"
]

func _ready() -> void:
	if Booleans.oil_barrel:
		current_line = 4
	else:
		current_line = 0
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

func handle_options(option: int) -> void:
	match current_line:
		3:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/AbandonedBuilding/abandoned_building.tscn")
		7:
			if option == 1:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/SmoreEnding/smore_scene.tscn")
			if option == 2:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/SmoreEnding/smore_scene.tscn")
			if option == 3:
				await FadeToBlack.fade_to_black(0.5)
				get_tree().change_scene_to_file("res://Scenes/SmoreEnding/smore_scene.tscn")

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
	if current_line in [3, 7]:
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
