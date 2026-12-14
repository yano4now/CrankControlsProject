extends Camera2D




@export var max_offset: float = 100.0
@export var smooth_speed: float = 5.0 

func _process(delta: float) -> void:

	var mouse_offset = get_viewport().get_mouse_position() - get_viewport_rect().size / 2.0

	var target_offset = mouse_offset.limit_length(max_offset)

	offset = offset.lerp(target_offset, smooth_speed * delta)
