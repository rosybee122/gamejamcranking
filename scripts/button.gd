extends Node2D
var bodyin : int = 0
@onready var sprite : Node = $Sprite2D
@onready var parent : Node = get_parent()
var thebodyin : bool = false
@onready var sparks : Node = $sparks
var forever : bool = false
var open : bool = false
var thebody : Node

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not sparks.emitting and forever:
		sparks.emitting = true
	if bodyin > 0 or forever:
		sprite.frame = 1
		open = true
	else:
		sprite.frame = 0
		open = false

	if bodyin > 0 and not forever:
		if thebodyin:
			if thebody.canhit:
				thebody.camerashake.stop()
				thebody.camerashake.play("camerashake")
				thebody.colorshift.play("4th stage")
				forever = true
				thebody.canhit = false
				thebody.velocity.y = -200 
				thebody.dashing = false

func _on_area_2d_body_entered(body):
	bodyin += 1
	if body.name == "PLAYER":
		thebodyin = true
		thebody = body



func _on_area_2d_body_exited(body):
	if body.name == "PLAYER":
		thebodyin = false
	bodyin -= 1
