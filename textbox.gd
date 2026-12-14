extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var stuff:Label


func close():
	animation_player.play("close")
	await animation_player.animation_finished
	queue_free()
