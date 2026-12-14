extends object

@onready var collect: CollisionShape2D = $Area2D/collect
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	super()
	Global.connect("reset",v)
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.key_count -= 1
		collect.set_deferred("disabled",true)
		collision_shape_2d.set_deferred("disabled",true)
		if Global.key_count == 0:
			Global.erro("you collected all the keys!")
		else:
			Global.erro(str(Global.key_count, " keys left"))
		visible = false
func v():
	freeze = false
	collect.set_deferred("disabled",false)
	collision_shape_2d.set_deferred("disabled",false)
	gravity_scale = 0
	visible=true
