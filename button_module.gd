extends module
@onready var animation_player: AnimationPlayer = $Button/AnimationPlayer


func _on_button_pressed() -> void:
	if obj == null:
		return
	AudioBus.play("Interact")
	animation_player.play("click")
	update()
