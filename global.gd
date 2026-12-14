extends Node


@warning_ignore("unused_signal")
signal reset
signal error
@warning_ignore("unused_signal")
signal next
signal keys_changed
signal r
var pencilmode:= false
var selected_object :object
var selected_module :module

var key_count = 1:
	set(value):
		key_count = value
		keys_changed.emit()

var link1:TextureButton
var link2:TextureButton

var taunts = ["Ooh almost almost",
"So close yet so far",
"Remember to look at your monitor",
"Don't forget to take breaks",
"Also play goblinki!",
"Haha you died",
"Nice try",
"You'll get used to it",
"That one wasn't close",
"Funny one",
"Keep coming back",
"Try harder",
"Get good",
"My grandma could do that",
"Bro",
"Try again",
"You'll get it this time i think"]

var objects = []

func _ready() -> void:
	count_keys()
	get_tree().scene_changed.connect(count_keys)
	connect("reset",count_keys)
	connect("reset",_reset)

func link():

	print(selected_object,selected_module)
	if selected_object and selected_module:
		link1.un_s()
		link2.un_s()
		if selected_object.banlist.has("Horizontal Module") and selected_module.type == "x_pos":
			link1 = null
			link2 = null
			erro(str(selected_object.name," is incompatible with Horizontal Module"))
		elif selected_object.banlist.has("Vertical Module") and selected_module.type == "y_pos":
			link1 = null
			link2 = null
			erro(str(selected_object.name," is incompatible with Vertical Module"))
		elif selected_object.banlist.has("Rotation Module") and selected_module.type == "rotation":
			link1 = null
			link2 = null
			erro(str(selected_object.name," is incompatible with the Rotation Module"))
		elif selected_object.banlist.has("Special Module") and selected_module.type == "special":
			link1 = null
			link2 = null
			erro(str(selected_object.name," is incompatible with the Special Module"))
		else:
			var l:Line2D = link1.get_node("Line2D")
			l.set_point_position(1,l.to_local(link2.get_node("node").global_position))
			l.visible = true
			selected_module.obj = selected_object
			link1.un_s()
			link2.un_s()
			link1 = null
			link2 = null
			selected_object = null
			selected_module = null
		selected_object = null
		selected_module = null
	elif selected_object and not selected_module:
		erro(str("selected: ",selected_object.name))
	elif selected_module and not selected_object:
		erro(str("selected: ",selected_module.name))
	
	
	

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("R"):
		r.emit()

func erro(text):
	AudioBus.play("Message")
	error.emit(text)

func count_keys():
	var total := 0
	for i in get_tree().get_nodes_in_group("key"):
		total += 1
	key_count = total
	

func _reset():
	erro(taunts.pick_random())
