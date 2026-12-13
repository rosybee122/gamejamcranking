extends Node2D
var bodyin : int 
@onready var text : Node = $RichTextLabel
var thebody : Node

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if bodyin > 0:
		text.visible = true
		if Input.is_action_just_pressed("E"):
			thebody.health.health = 3
			Music.collectin()
			Informationholder.saving()
	else:
		text.visible = false

func _on_area_2d_body_entered(body):
	thebody = body
	bodyin += 1


func _on_area_2d_body_exited(_body):
	bodyin -= 1
