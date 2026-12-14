extends module

@onready var crank: Sprite2D = $Crank
@onready var line: Line2D = $line

@onready var left: Node2D = $Left
@onready var right: Node2D = $Right




func _on_button_button_down() -> void:
	if obj == null:
		return
	hold = true


func _on_button_button_up() -> void:
	if obj == null:
		return
	line.visible = false
	hold = false

func _process(_delta: float) -> void:
	if obj == null:
		return
	if hold:
		line.set_point_position(0,get_local_mouse_position())
		line.set_point_position(1,to_local(crank.global_position))
		line.visible = true
	
	
	crank.position.x = clampf(obj.position.x / amplitude * 400,left.position.x,right.position.x)

		

func _physics_process(_delta: float) -> void:
	if obj == null:
		return
	if hold:
		value = clampf(get_local_mouse_position().x,left.position.x,right.position.x) / 400
		update()
