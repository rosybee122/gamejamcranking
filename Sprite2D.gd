extends Sprite2D
var boxes : Array = []
@onready var rocktext : Node = $rocktext
const box = preload("res://box.tscn")
@onready var marker : Node = $"../Marker2D"
@onready var explain : Node = $RichTextLabel
var bodyin : int 
# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if bodyin >0:
		explain.visible = true
	else:
		explain.visible = false
	rocktext.text = str(boxes.size())
	var boxamount : Array = []
	for i in get_tree().get_nodes_in_group("BOX"):
		boxamount.append(i)
	boxes = boxamount
	if bodyin > 0:
		if Input.is_action_just_pressed("E"):
			if boxes.size() >= 3:
				boxes.erase(boxes[-1])
				boxes[-1].queue_free()
			var thebox = box.instantiate()
			thebox.add_to_group("BOX")
			thebox.global_position = marker.global_position
			get_tree().current_scene.add_child.call_deferred(thebox)
			Music.breakin()
		


func _on_area_2d_body_entered(_body):
	bodyin += 1


func _on_area_2d_body_exited(_body):
	bodyin -= 1
