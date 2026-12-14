extends object

@export var kill_time :float = 1
var can = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and can:
		AudioBus.play("Defeat")
		can =  false
		#body.get_node("CollisionShape2D").set_deferred("disabled",true)#<--
		body.set_deferred("freeze",true)
		await get_tree().create_timer(kill_time).timeout
		Global.reset.emit()
		can = true
		#get_tree().reload_current_scene()
