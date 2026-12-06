extends Control

var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween: Tween
@onready var textbox = $Label

var current_line: int = 0
var dialogue: Array[String] = [
	"What a nice night it is out here... It's the perfect weather to go camping!",
	"Hanging out in nature, relaxing by the fire, looking up at the stars...",
	"It's the best! But the my favorite part is...",
	"Making s'mores!",
	"...",
	"I forgot the rest of my matches at home.",
	"I guess I'll have to find materials to keep this fire going.",
	"The bigger the fire, the better!",
	"I'll look around the area and see if I can find anything.",
	"Where will you go?\n\n[1] Go into the forest\n[2] Go into the field\n[3] Go to the beach"
]

func _ready() -> void:
	if Booleans.seen_intro:
		current_line = 9
	else:
		current_line = 0
		Booleans.seen_intro = true
	show_current_line()
	await FadeToBlack.fade_to_next_scene(0.5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_float) -> void:
	if Input.is_action_just_pressed("next_line"):
		if tween and tween.is_running():
			tween.kill()
			textbox.visible_ratio = 1.0
		else:
			advance_dialogue()
	if Input.is_action_just_pressed("Option_1"):
		if is_line_option_selection:
			match current_line:
				9:
					is_advance_dialogue_enabled = true
					is_line_option_selection = false
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Forest/forest_scene.tscn")
		else:
			return
	if Input.is_action_just_pressed("Option_2"):
		if is_line_option_selection:
			match current_line:
				9:
					is_advance_dialogue_enabled = true
					is_line_option_selection = false
					current_line += 2
					show_current_line()

func show_current_line():
	if current_line < dialogue.size():
		textbox.text = dialogue[current_line]
		textbox.visible_ratio = 0.0
		tween = create_tween()
		var typing_duration = dialogue[current_line].length() * 0.03
		tween.tween_property(textbox, "visible_ratio", 1.0, typing_duration)

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	else:
		current_line += 1
		show_current_line()
		match current_line:
			9:
				is_advance_dialogue_enabled = false
				is_line_option_selection = true
