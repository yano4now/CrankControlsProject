extends TextureButton


func _on_pressed() -> void:
	#get_tree().change_scene_to_packed(preload("res://prototype.tscn"))
	Global.next.emit()
	AudioBus.play("DoorClose")
