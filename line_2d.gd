extends Line2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	default_color = Color(randf_range(0,1),randf_range(0,1),randf_range(0,1),0.5)
