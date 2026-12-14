extends object

@onready var colli: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	super()
	Global.connect("reset",c)

func c():
	colli.set_deferred("disabled",false)
	print("yo")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	Global.count_keys()
