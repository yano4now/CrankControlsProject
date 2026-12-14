class_name object extends RigidBody2D

var is_grounded: bool = false
const tip = preload("res://textbox.tscn")
@export var torque_mult := 1
@export var banlist:Array[String] = []
@export_enum("player","platform","key","killbox") var type:="player"
@onready var default = self.transform
@onready var default_ang = self.angular_velocity
@onready var default_lin = self.linear_velocity
var tween : Tween

func _ready() -> void:
	Global.connect("reset",reset_position)
	connect("mouse_entered",spawn_tooltip)

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.pencilmode and not Global.objects.has(self):
			Global.objects.append(self)
			%List.add(self)
			print(Global.objects)
		elif Global.pencilmode and Global.objects.has(self):
			Global.erro(str(name," is already on the list"))

func special():
	match type:
		"player":
			if is_grounded:
				apply_central_impulse(Vector2(0, -1500))
		"platform":
			modulate = Color(0.298, 0.298, 0.298, 0.608)
			for i in get_children():
				if i is CollisionShape2D:
					i.disabled = true
			await get_tree().create_timer(1).timeout
			modulate = Color(1.0, 1.0, 1.0, 1.0)
			for i in get_children():
				if i is CollisionShape2D:
					i.disabled = false
		"key":
			gravity_scale = 15

func spawn_tooltip():
	if banlist != [] and Global.pencilmode:
		var textbox = tip.instantiate()
		textbox.stuff.text = "\n".join(banlist)

		textbox.global_position = get_global_mouse_position()
		get_tree().root.add_child(textbox)
		connect("mouse_exited",textbox.close)

func reset_position():
	if tween:
		tween.kill()
	linear_velocity = Vector2.ZERO 
	angular_velocity = 0.0
	freeze = true
	tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(self,"transform",default,0.3).set_ease(Tween.EASE_OUT)
	await tween.finished

	PhysicsServer2D.body_set_state(
	get_rid(),
	PhysicsServer2D.BODY_STATE_TRANSFORM,
	get_parent().global_transform * default
)
	PhysicsServer2D.body_set_state(
		get_rid(),
		PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY,
		default_lin#Vector2.ZERO
	)
	PhysicsServer2D.body_set_state(
		get_rid(),
		PhysicsServer2D.BODY_STATE_ANGULAR_VELOCITY,
		default_ang#0.0
	)
	freeze = false
	
	

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if not type == "player":
		return
	is_grounded = false
	for i in state.get_contact_count():
		var normal: Vector2 = state.get_contact_local_normal(i)
		if normal.dot(Vector2.UP) > 0.7:
			is_grounded = true
			break
