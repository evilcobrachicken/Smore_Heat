extends Control

var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween: Tween
@onready var textbox = $Label

var current_line: int = 0
var dialogue: Array[String] = [
	"line 1"
]

func _ready() -> void:
	show_current_line()
	await FadeToBlack.fade_to_next_scene(0.5)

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
		else:
			return
	if Input.is_action_just_pressed("Option_2"):
		if is_line_option_selection:
			match current_line:
				9:
					is_advance_dialogue_enabled = true
					is_line_option_selection = false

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
