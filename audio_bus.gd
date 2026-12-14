extends Node


func play(sound:String):
	for i:AudioStreamPlayer2D in get_children():
		if i.name == sound:
			i.pitch_scale = randf_range(0.9,1.1)
			i.play()

func loop(sound:String):
	for i:AudioStreamPlayer2D in get_children():
		if i.name == sound:
			i.playing = true
