extends Control

var image_loading: bool = false
var is_advance_dialogue_enabled: bool = true
var is_line_option_selection: bool = false
var tween_text: Tween
var tween_image: Tween
@onready var textbox = $Label
@onready var item_cinnamon = $CanvasLayer/TextureRect
@onready var item_charcoal = $CanvasLayer2/TextureRect
@onready var bottle = $AudioStreamPlayer2
@onready var charcoal_sfx = $AudioStreamPlayer3

var current_line: int = 0
var dialogue: Array[String] = [
	"There's a person setting up their camp.\n- Hey! Are you also camping around here?",
	"The camper welcomes you into their campsite. You notice a pile of trash in the corner of the camp. What will you do?\n[1] Check out the pile of trash\n[2] Go to the field\n[3] Return to campsite\n[4] Look around the area",
	"The camper welcomes you into their campsite. You notice a pile of trash in the corner of the camp. What will you do?\n\n[1] Check out the pile of trash\n[2] Go to the field\n[3] Return to campsite",
	"The camper notices you looking around.\n- Are you looking for something? What will you do?\n\n[1] Ask the camper for materials\n[2] Look around the campfire",
	"The camper notices you looking around.\n- Are you looking for something? What will you do?\n\n[1] Ask the camper for materials",
	"The camper notices you looking around.\n- Are you looking for something? What will you do?\n\n[1] Look around the campfire",
	"'Do you have anything that I can use to make s'mores?'",
	"- Hmm... I have a jar of cinnamon, but I can't just give it away for free. Maybe we could do a trade?",
	"- That fish you have can work! I've been wanting to grill some fish by the fire.",
	"Trade the fish for the cinnamon?\n\n[1] Yes\n[2] No",
	"- Thanks for the fish! Good luck with your s'mores!",
	"You obtain a bottle of cinnamon!",
	"- No? That's fine, but I'll be here if you ever want to trade that fish!",
	"You spot some charcoal near the edge of the firepit.",
	"Pick some charcoal?\n\n[1] Yes\n[2] No",
	"'Ow!' You juggle the charcoal between your hands like a hot potato.",
	"The camper gives you a strange look, but ultimately decides not to say anything.",
	"You obtain some charcoal!",
]

func _ready() -> void:
	show_current_line()
	item_charcoal.modulate.a = 0.0
	item_cinnamon.modulate.a = 0.0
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
		1, 2:
			match option:
				1:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/TrashPile/trash_pile.tscn")
				2:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Field/field_scene.tscn")
				3:
					await FadeToBlack.fade_to_black(0.5)
					get_tree().change_scene_to_file("res://Scenes/Campfire/campfire_scene.tscn")
				4:
					if current_line == 1:
						if Booleans.cinnamon:
							go_to_line(5)
						elif Booleans.charcoal:
							go_to_line(4)
						else:
							go_to_line(3)
		3:
			if option == 1:
				go_to_line(6)
			elif option == 2:
				go_to_line(13)
		4:
			if option == 1:
				go_to_line(6)
		5: 
			if option == 1:
				go_to_line(13)
		9:
			if option == 1:
				go_to_line(10)
			if option == 2:
				go_to_line(12)
		14:
			if option == 1:
				go_to_line(15)
			if option == 2:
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
	if current_line in [1, 2, 3, 4, 5, 9, 14]:
		is_advance_dialogue_enabled = false
		is_line_option_selection = true
	else:
		is_advance_dialogue_enabled = true
		is_line_option_selection = false
	if current_line in [11]:
		image_loading = true
		bottle.play()
		tween_image = create_tween()
		tween_image.tween_property(item_cinnamon, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false
	if current_line in [17]:
		image_loading = true
		charcoal_sfx.play()
		tween_image = create_tween()
		tween_image.tween_property(item_charcoal, "modulate:a", 1.0, 1.0)
		TranslucentBackground.fade_in(1.0)
		await tween_image.finished
		image_loading = false

func advance_dialogue():
	if not is_advance_dialogue_enabled:
		return
	match current_line:
		0:
			if Booleans.cinnamon and Booleans.charcoal:
				go_to_line(2)
			else:
				go_to_line(1)
		7:
			if Booleans.fish:
				go_to_line(8)
			else:
				go_to_line(1)
		11:
			Booleans.cinnamon = true
			tween_image = create_tween()
			tween_image.tween_property(item_cinnamon, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.cinnamon and Booleans.charcoal:
				go_to_line(2)
			else:
				go_to_line(1)
		12:
				go_to_line(1)
		17:
			Booleans.charcoal = true
			tween_image = create_tween()
			tween_image.tween_property(item_charcoal, "modulate:a", 0.0, 1.0)
			TranslucentBackground.fade_out(1.0)
			if Booleans.cinnamon and Booleans.charcoal:
				go_to_line(2)
			else:
				go_to_line(1)
		_:
			go_to_line(current_line + 1)
