extends VBoxContainer
var s = preload("res://text.tscn")

func _ready() -> void:
	Global.connect("error",add_text)
func add_text(tex):
	var label = s.instantiate()
	label.text = str(tex)
	add_child(label)
