extends CanvasLayer

@onready var screen = $ColorRect

func _ready() -> void:
	screen.color.a = 0.0

func fade_to_black(duration: float = 1.0):
	var tween = create_tween()
	tween.tween_property(screen, "color:a", 1.0, duration)
	await tween.finished

func fade_to_next_scene(duration: float = 1.0):
	var tween = create_tween()
	tween.tween_property(screen, "color:a", 0.0, duration)
	await tween.finished
