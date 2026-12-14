class_name module extends Sprite2D

@export var connector : TextureButton
@export var wire :Line2D
var hold := false:
	set(value):
		if value == true:
			AudioBus.play("Hold")
		else:
			AudioBus.play("Release")
		hold = value
		
@export var obj : object
@export var value:float
@export var amplitude:int = 40
@export var movespeed:int = 10
@export_enum("rotation","x_pos","y_pos","button") var type = "rotation"

func _ready() -> void:
	Global.connect("reset",restart)
	connector.pressed.connect(connectorpress)

func link(_port1,_port2,i : object):
	if i.banlist.has(type):
		return
	obj = i

func update():
	match type:
		"rotation":
			obj.angular_velocity = clampf(angle_difference(obj.rotation,value) * movespeed * obj.torque_mult,-18.0,18.0)
		"x_pos":
			if obj.contact_monitor:
				for i in obj.get_colliding_bodies():
					if i is RigidBody2D:
						if i.gravity_scale > 0:
							i.linear_velocity.x = (value * amplitude - obj.position.x) * movespeed * 0.75
			obj.linear_velocity.x = (value * amplitude - obj.position.x) * movespeed
		"y_pos":
			obj.linear_velocity.y = (value * amplitude - obj.position.y) * movespeed
		"button":
			obj.special()

func connectorpress():
	AudioBus.play("Interact")
	if Global.link1 != connector:
		if Global.link1:
			Global.link1.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
		Global.link1 = connector
		Global.selected_module = self
		connector.self_modulate = Color(0.89, 0.996, 0.059, 1.0)
		Global.link()
		
	elif connector == Global.link1:
		Global.link1 = null
		Global.selected_module = null
		connector.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	#Global.link1 = connector
	
	

func restart():
	hold = false
	value = 0
