extends module

@onready var crank: Node2D = $Crank
@onready var upper_knob: Sprite2D = $Crank/UpperKnob


@onready var line: Line2D = $line










var returning := false
	#object.angular_velocity = clampf(angle_difference(object.rotation, visual) * 30.0,-max_turn_speed, max_turn_speed)

func _process(_delta: float) -> void:
	if obj == null:
		return
	if hold:
		line.set_point_position(0,get_local_mouse_position())
		line.set_point_position(1,to_local(upper_knob.global_position))
		line.visible = true
	crank.rotation = obj.rotation
		
func _physics_process(_delta: float) -> void:
	if obj == null:
		return

	
	if hold:
		value = get_angle_to(get_global_mouse_position()) + deg_to_rad(90)
		
		update()

func _on_button_button_down() -> void:
	if obj == null:
		return
	hold = true


func _on_button_button_up() -> void:
	if obj == null:
		return
	line.visible = false
	hold = false
