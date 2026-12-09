extends CanvasLayer

@onready var background = $ColorRect

func _ready() -> void:
	background.modulate.a = 0.0

func fade_in(duration: float = 1.0):
	var tween = create_tween()
	tween.tween_property(background, "modulate:a", 1.0, duration)
	await tween.finished

func fade_out(duration: float = 1.0):
	var tween = create_tween()
	tween.tween_property(background, "modulate:a", 0.0, duration)
	await tween.finished
