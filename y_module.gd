extends module


@onready var crank: Sprite2D = $Crank
@onready var up: Node2D = $Up
@onready var down: Node2D = $Down
@onready var line: Line2D = $line





func _on_button_button_down() -> void:
	if obj == null:
		return
	hold = true
	


func _on_button_button_up() -> void:
	if obj == null:
		return
	hold = false
	line.visible = false

func _process(_delta: float) -> void:
	if obj == null:
		return
	if hold:
		line.set_point_position(0,get_local_mouse_position())
		line.set_point_position(1,to_local(crank.global_position))
		line.visible = true
	
	
	crank.position.x = clampf(obj.position.y / amplitude * 400,up.position.x,down.position.x)

		

func _physics_process(_delta: float) -> void:
	if obj == null:
		return
	if hold:
		value = clampf(get_local_mouse_position().x,up.position.x,down.position.x) / 400
		update()
