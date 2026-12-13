extends Node2D
var boxsaver : Array = []
var removeboxes : Array = []
const box = preload("res://box.tscn")
var roomsentered : Array = []
var changeto : int 
var buttons : Array = []
var playersave : Array = []
var savestart : bool 
var returntomenu : bool = false
@onready var animation : Node = $AnimationPlayer
var removebuttons : Array = []
var letters : Array = []
var slingshots : Array = []
var scenes : Array = []
var notes : Array = []
var lastworld : Array


func _process(_delta):
	pass
func _ready():
	if FileAccess.file_exists("user://SAVEFILE.save"):
		var savingarray : Array = []
		var savefile = FileAccess.open("user://SAVEFILE.save", FileAccess.READ)
		while savefile.get_position() < savefile.get_length():
			var json_string = savefile.get_line()
			var json = JSON.new()
			json.parse(json_string)
			var data = json.data
			savingarray.append(data)
		playersave = savingarray[0]
		slingshots = savingarray[1]
		boxsaver = savingarray[2]
		roomsentered = savingarray[3]
		buttons = savingarray[4]
		letters = savingarray[5]
		notes = savingarray[6]
		scenes = savingarray[7]
		savefile.close()

func start():
	if FileAccess.file_exists("user://SAVEFILE.save"):
		var savingarray : Array = []
		var savefile = FileAccess.open("user://SAVEFILE.save", FileAccess.READ)
		while savefile.get_position() < savefile.get_length():
			var json_string = savefile.get_line()
			var json = JSON.new()
			json.parse(json_string)
			var data = json.data
			savingarray.append(data)
		playersave = savingarray[0]
		slingshots = savingarray[1]
		boxsaver = savingarray[2]
		roomsentered = savingarray[3]
		buttons = savingarray[4]
		letters = savingarray[5]
		notes = savingarray[6]
		scenes = savingarray[7]
		savefile.close()
		for i in playersave:
			savestart = false
			get_tree().change_scene_to_file.call_deferred("res://" + i[2] + ".tscn")
	else:
		get_tree().change_scene_to_file.call_deferred("res://world0.tscn")
func loading():
	if FileAccess.file_exists("user://SAVEFILE.save"):
		var savingarray : Array = []
		var savefile = FileAccess.open("user://SAVEFILE.save", FileAccess.READ)
		while savefile.get_position() < savefile.get_length():
			var json_string = savefile.get_line()
			var json = JSON.new()
			json.parse(json_string)
			var data = json.data
			savingarray.append(data)
		playersave = savingarray[0]
		slingshots = savingarray[1]
		boxsaver = savingarray[2]
		roomsentered = savingarray[3]
		buttons = savingarray[4]
		letters = savingarray[5]
		notes = savingarray[6]
		scenes = savingarray[7]
		savefile.close()
	if not savestart:
		for i in playersave:
			for collect in get_tree().get_nodes_in_group("COLLECTABLE"):
				if i[0]:
					if collect.dash:
						collect.queue_free()
				if i[1]:
					if collect.throw:
						collect.queue_free()
			for you in get_tree().get_nodes_in_group("PLAYER"):
				you.dash = i[0]
				you.global_position.x = i[3]
				you.global_position.y = i[4]
				you.throw = i[1]
		if roomsentered.find(get_tree().current_scene.name) == -1:
			roomsentered.append(get_tree().current_scene.name)
		else:
			for i in slingshots:
				if i[1] == get_tree().current_scene.name:
					if not i[0]:
						for wall in get_tree().get_nodes_in_group("BROKENWALL"):
							if wall.name == i[2]:
								wall.set_layer_enabled(0, false)
								for child in wall.get_children():
									if child is TileMap:
										child.set_layer_enabled(0,true)
									if child.name.begins_with("slingshot"):
										child.queue_free()
									if child.name.begins_with("spar"):
										child.emitting = true
								break
			for i in buttons:
				if i[3] == get_tree().current_scene.name:
					for button in get_tree().get_nodes_in_group("BUTTONS"):
						if i[0] == button.get_parent().name:
							if i[1] == button.name:
								button.forever = i[2]
								break
			for item in removebuttons:
				buttons.erase(item)

			for boxes in get_tree().get_nodes_in_group("BOX"):
				boxes.queue_free()
			for i in boxsaver:
				if i[2] == get_tree().current_scene.name:
					var boxnode = box.instantiate()
					boxnode.global_position.x = i[0]
					boxnode.global_position.y = i[1]
					get_tree().current_scene.add_child.call_deferred(boxnode)
					removeboxes.append(i)
			for i in get_tree().get_nodes_in_group("LETTERS"):
				if i.letter in letters:
					i.queue_free()
			for i in get_tree().get_nodes_in_group("NOTES"):
				if i.note in notes:
					i.queue_free()
			for item in removeboxes:
				boxsaver.erase(item)
		playersave = []
		removeboxes = []
	if returntomenu:
		get_tree().change_scene_to_file("res://menu.tscn")
	if savestart:
		start()
		savestart = false

func saving():
	for i in get_tree().get_nodes_in_group("PLAYER"):
		var array : Array = []
		array.append(i.dash)
		array.append(i.throw)
		array.append(i.get_parent().name)
		array.append(i.global_position.x)
		array.append(i.global_position.y)
		array.append(3)
		playersave.append(array)
	for i in get_tree().get_nodes_in_group("BOX"):
		if i.visible:
			var array : Array = []
			array.append(i.global_position.x)
			array.append(i.global_position.y)
			array.append(i.get_parent().name)
			boxsaver.append(array)
	for i in get_tree().get_nodes_in_group("BUTTONS"):
		var array : Array = []
		array.append(i.get_parent().name)
		array.append(i.name)
		array.append(i.forever)
		array.append(i.get_parent().get_parent().name)
		buttons.append(array)
	for i in get_tree().get_nodes_in_group("BROKENWALL"):
		var array : Array = []
		array.append(i.is_layer_enabled(0))
		array.append(i.get_parent().name)
		array.append(i.name)
		slingshots.append(array)
	animation.play("saving")
	var savingarray : Array = []
	savingarray.append(playersave)
	savingarray.append(slingshots)
	savingarray.append(boxsaver)
	savingarray.append(roomsentered)
	savingarray.append(buttons)
	savingarray.append(letters)
	savingarray.append(notes)
	savingarray.append(scenes)
	var savefile = FileAccess.open("user://SAVEFILE.save", FileAccess.WRITE)
	for item in savingarray:
		var jsonstring = JSON.stringify(item)
		savefile.store_line(jsonstring)
	savefile.close()
	animation.play("saved")
	if not returntomenu:
		loading()
	else:
		returntomenu = false
		get_tree().change_scene_to_file.call_deferred("res://menu.tscn")


func scenechange():
	var yuh = get_tree().current_scene.name
	lastworld = yuh.split()
	for i in get_tree().get_nodes_in_group("PLAYER"):
		var array : Array = []
		array.append(i.dash)
		array.append(i.throw)
		array.append(i.get_parent().name)
		array.append(i.global_position.x)
		array.append(i.global_position.y)
		array.append(i.health.health)
		playersave.append(array)
	for i in get_tree().get_nodes_in_group("BOX"):
		if i.visible:
			var array : Array = []
			array.append(i.global_position.x)
			array.append(i.global_position.y)
			array.append(i.get_parent().name)
			boxsaver.append(array)
	for i in get_tree().get_nodes_in_group("BUTTONS"):
		var array : Array = []
		array.append(i.get_parent().name)
		array.append(i.name)
		array.append(i.forever)
		array.append(i.get_parent().get_parent().name)
		buttons.append(array)
	for i in get_tree().get_nodes_in_group("BROKENWALL"):
		var array : Array = []
		array.append(i.is_layer_enabled(0))
		array.append(i.get_parent().name)
		array.append(i.name)
		slingshots.append(array)
	get_tree().change_scene_to_file.call_deferred("res://world" + str(changeto) + ".tscn")


func sceneentered():
	for i in playersave:
		for collect in get_tree().get_nodes_in_group("COLLECTABLE"):
			if i[0]:
				if collect.dash:
					collect.queue_free()
			if i[1]:
				if collect.throw:
					collect.queue_free()
		for you in get_tree().get_nodes_in_group("PLAYER"):
			you.dash = i[0]
			you.throw = i[1]
			you.health.health = i[5]
	if lastworld:
		if lastworld.size() == 7:
			var number = int(lastworld[5] + lastworld[6])
			for changer in get_tree().get_nodes_in_group("SCENECHANGER"):
				if number == changer.tolevel:
					for you in get_tree().get_nodes_in_group("PLAYER"):
						you.global_position = changer.goto
		else:
			var number = int(lastworld[5])
			for changer in get_tree().get_nodes_in_group("SCENECHANGER"):
				if number == changer.tolevel:
					for you in get_tree().get_nodes_in_group("PLAYER"):
						you.global_position = changer.goto
	
	if not get_tree().current_scene.name in roomsentered:
		roomsentered.append(get_tree().current_scene.name)
	else:
		for i in slingshots:
			if i[1] == get_tree().current_scene.name:
				if not i[0]:
					for wall in get_tree().get_nodes_in_group("BROKENWALL"):
						if wall.name == i[2]:
							wall.set_layer_enabled(0, false)
							for child in wall.get_children():
								if child is TileMap:
									child.set_layer_enabled(0,true)
								if child.name.begins_with("slingshot"):
									child.queue_free()
								if child.name.begins_with("spar"):
									child.emitting = true
							break
		for i in buttons:
			if i[3] == get_tree().current_scene.name:
				for button in get_tree().get_nodes_in_group("BUTTONS"):
					if i[0] == button.get_parent().name:
						if i[1] == button.name:
							button.forever = i[2]
							break
		for item in removebuttons:
			buttons.erase(item)

		for boxes in get_tree().get_nodes_in_group("BOX"):
			boxes.queue_free()
		for i in boxsaver:
			if i[2] == get_tree().current_scene.name:
				var boxnode = box.instantiate()
				boxnode.global_position.x = i[0]
				boxnode.global_position.y = i[1]
				get_tree().current_scene.add_child.call_deferred(boxnode)
				removeboxes.append(i)
		for i in get_tree().get_nodes_in_group("LETTERS"):
			if i.letter in letters:
				i.queue_free()
		for i in get_tree().get_nodes_in_group("NOTES"):
			if i.note in notes:
				i.queue_free()
	for item in removeboxes:
		boxsaver.erase(item)
	playersave = []
	removeboxes = []

# Called every frame. 'delta' is the elapsed time since the previous frame.
