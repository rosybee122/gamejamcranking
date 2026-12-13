extends Node2D
const bee = preload("res://bee.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	Informationholder.sceneentered()
	for i in range(randi_range(3,10)):
		var thebee = bee.instantiate()
		var x = randi_range(-2000,2000)
		var y = randi_range(-2000,2000)
		thebee.global_position = Vector2(x,y) + self.global_position
		get_tree().current_scene.add_child.call_deferred(thebee)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
