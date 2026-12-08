extends Control

var longer_timer: bool = false
var on_input_timer: bool = false
@onready var small_fire_neutral = $SmallFireN
@onready var med_fire_neutral = $MediumFireN
@onready var big_fire_neutral = $BigFireN
@onready var small_fire_good = $SmallFireD
@onready var med_fire_good = $MediumFireD
@onready var big_fire_good = $BigFireD
@onready var giant_fire = $GiantFire
@onready var dubious_fire = $DubiousFire
@onready var sad_smore = $SadSmore
@onready var nice_smore = $NiceSmore
@onready var good_smore = $GoodSmore
@onready var goat_smore = $GOATSmore
@onready var dubious_smore = $DubiousSmore

func _ready() -> void:
	small_fire_neutral.visible = false
	med_fire_neutral.visible = false
	big_fire_neutral.visible = false
	small_fire_good.visible = false
	med_fire_good.visible = false
	big_fire_good.visible = false
	giant_fire.visible = false
	dubious_fire.visible = false
	sad_smore.visible = false
	nice_smore.visible = false
	good_smore.visible = false
	goat_smore.visible = false
	dubious_smore.visible = false
	if Booleans.oil_barrel:
		small_fire_good.visible = true
	elif Booleans.dog_poop:
		dubious_fire.visible = true
	else:
		small_fire_neutral.visible = true
	await FadeToBlack.fade_to_next_scene(0.5)

func _process(_float) -> void:
	if Input.is_action_just_pressed("next_line"):
		if on_input_timer:
			return
		elif giant_fire.visible:
			change_image()
			on_input_timer = true
			await get_tree().create_timer(7.0).timeout
			on_input_timer = false
		else:
			change_image()
			on_input_timer = true
			await get_tree().create_timer(2.0).timeout
			on_input_timer = false
			
func change_image():
	if small_fire_good.visible:
		await FadeToBlack.fade_to_black(0.7)
		small_fire_good.visible = false
		med_fire_good.visible = true
		await FadeToBlack.fade_to_next_scene(0.7)
	elif med_fire_good.visible:
		await FadeToBlack.fade_to_black(0.7)
		med_fire_good.visible = false
		big_fire_good.visible = true
		await FadeToBlack.fade_to_next_scene(0.7)
	elif big_fire_good.visible:
		await FadeToBlack.fade_to_black(0.7)
		big_fire_good.visible = false
		giant_fire.visible = true
		await FadeToBlack.fade_to_next_scene(0.7)
	elif giant_fire.visible:
		await FadetoWhite.fade_to_black(2.0)
		giant_fire.visible = false
		goat_smore.visible = true
		await get_tree().create_timer(1.5).timeout
		await FadetoWhite.fade_to_next_scene(2.0)
