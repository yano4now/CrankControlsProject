extends object

@onready var exit: CollisionShape2D = $Area2D/exit
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	_check()
	super()
	Global.connect("keys_changed",_check)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and Global.key_count == 0:
		AudioBus.play("DoorClose")
		body.set_deferred("freeze",true)
		exit.set_deferred("disabled",true)
		collision_shape_2d.set_deferred("disabled",true)
		Global.next.emit()
		
func _check():
	if Global.key_count == 0:
		AudioBus.play("DoorOpen")
		sprite_2d.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	else:
		sprite_2d.self_modulate = Color(0.245, 0.245, 0.245, 1.0)
