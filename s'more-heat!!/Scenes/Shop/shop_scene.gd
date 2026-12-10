extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_ginger = $CanvasLayer/TextureRect
@onready var bottle_sfx = $AudioStreamPlayer2

var current_line: int = 0
var dialogue: Array[String] = [
	"The door jingles as you open the door. The shopkeeper waves at you.\n- Welcome! Can I help you with anything?",
	"The shopkeeper gives you a warm smile. What will you do?\n\n[1] Leave the shop and return to the river\n[2] Return to campsite\n[3] Ask what they have for sale",
	"The shopkeeper gives you a warm smile. What will you do?\n\n[1] Leave the shop and return to the river\n[2] Return to campsite",
	"'Do you have anything that I can use to make s'mores?'",
	"- S'mores? Let me take a look around.",
	"The shopkeeper goes into a back room. You hear them rummaging through several boxes.",
	"They return with a jar in their hand.\n- I have some ginger you can use!",
	"You go through your pockets and find the old coin you found earlier.",
	"Buy the ginger with the old coin?\n\n[1] Yes\n[2] No",
	"'Can I buy the ginger with this?'",
	"The shopkeeper takes the coin and inspects it carefully.",
	"- No way! This is a limited edition coin! I've been looking for this one for a long time! Here, you can have it!",
	"You obtain some ginger!",
	"You go through your pockets and realize you don't have any money.",
	"'Um... Is it okay if I come back later?'",
	"- Of course!",
	"- I still have that ginger from earlier if you still want it!",
	"- Come back soon!",
	"- Come back soon!",
]

func _ready() -> void:
	show_current_line()
	item_ginger.modulate.a = 0.0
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
					go_to_line(17)
				2:
					go_to_line(18)
				3:
					if current_line == 1:
						if Booleans.asked_shopkeeper:
							go_to_line(16)
						else:
							go_to_line(3)
		8:
			if option == 1:
				go_to_line(9)
			elif option == 2:
				go_to_line(14)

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
	if current_line in [1, 2, 8]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [12]:
		image_loading = true
		bottle_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_ginger, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.ginger:
				go_to_line(2)
			else:
				go_to_line(1)
		3:
			Booleans.asked_shopkeeper = true
			go_to_line(4)
		6:
			if Booleans.old_coin:
				go_to_line(7)
			else:
				go_to_line(13)
		12:
			Booleans.ginger = true
			tween_image = create_tween()
			tween_image.tween_property(item_ginger, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			go_to_line(2)
		15:
			go_to_line(1)
		16:
			if Booleans.old_coin:
				go_to_line(7)
			else:
				go_to_line(13)
		17:
			await FadeToBlack.fade_to_black(0.5)
			get_tree().change_scene_to_file("res://Scenes/River/river_scene.tscn")
		18:
			await FadeToBlack.fade_to_black(0.5)
			get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
		_:
			go_to_line(current_line + 1)
