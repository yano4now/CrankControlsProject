extends ColorRect

@export var next_level : PackedScene
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	Global.connect("next",next)
	Global.connect("r",r)

func next():
	if not next_level:
		return
	animation_player.play("end")
	await animation_player.animation_finished
	get_tree().change_scene_to_packed(next_level)

func r():
	animation_player.play("end")
	await animation_player.animation_finished
	get_tree().reload_current_scene()
