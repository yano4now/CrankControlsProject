extends Line2D



func _ready() -> void:
	Global.connect("reset",dis)

func dis():
	visible = false
