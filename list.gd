extends ColorRect

const label = preload("res://label.tscn")
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var outline: Sprite2D = $outline

@onready var cursor: Node2D = $Cursor
@onready var cosmetic: Sprite2D = $Cursor/cosmetic
@onready var where_to_go: Node2D = $Cursor/where_to_go
@onready var holder: Sprite2D = $Holder
@onready var button: Button = $Button





func _on_button_pressed() -> void:
	if Global.pencilmode:
		AudioBus.play("DropPencil")
		outline.visible = false
		Global.pencilmode = false
		var tween = get_tree().create_tween()
		tween.tween_property(cosmetic,"global_position",holder.global_position, 0.1)
		tween.parallel().tween_property(cosmetic,"rotation",holder.rotation, 0.1)
	else:
		AudioBus.play("GrabPencil")
		outline.visible = true
		Global.pencilmode = true
		var tween = get_tree().create_tween()
		tween.tween_property(cosmetic,"position",where_to_go.position, 0.1)
		tween.parallel().tween_property(cosmetic,"rotation",where_to_go.rotation, 0.1)
		cosmetic.global_position = where_to_go.global_position
		

func _process(_delta: float) -> void:
	if Global.pencilmode:
		cursor.global_position = get_global_mouse_position()

func add(o:RigidBody2D):
	var l = label.instantiate()
	l.text = o.name
	v_box_container.add_child(l)
	AudioBus.play("Draw")
	Global.erro(str(o.name," added to the list"))
	l.get_node("Button").connect("pressed",select.bind(o,l))

func select(o:RigidBody2D,l):
	AudioBus.play("Interact")
	var bn = l.get_node("Button")
	if Global.link2 != bn:
		if Global.link2:
			Global.link2.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
		Global.link2 = bn
		Global.selected_object = o
		bn.self_modulate = Color(0.89, 0.996, 0.059, 1.0)
		Global.link()
	elif bn == Global.link2:
		Global.link2 = null
		Global.selected_object = null
	#	Global.link()
		bn.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	
