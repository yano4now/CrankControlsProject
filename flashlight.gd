extends PointLight2D


@export var min_pos := Vector2(50, 50)
@export var max_pos := Vector2(1152, 648)
@export var move_duration := 2

func _ready() -> void:
	_move()

func _move() -> void:
	var goto := Vector2(randf_range(min_pos.x, max_pos.x),randf_range(min_pos.y, max_pos.y))
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position", goto, move_duration)
	tween.finished.connect(_move)
