extends CharacterBody2D
@onready var right : bool
@onready var lever : Node = $rightlever
@onready var rightposition : Vector2 = $right.global_position
@onready var leftposition : Vector2 = $left.global_position

# Called when the node enters the scene tree for the first time.
func _ready():
	$Timer.set_wait_time(rightposition.distance_to(leftposition)/3000)
	

func _physics_process(_delta):
	if lever.name == "leftlever" and not global_position.x >= rightposition.x:
		velocity.x = 3000
	elif lever.name == "leftlever":
		velocity.x = 0
	if lever.name == "rightlever" and not global_position.x <= leftposition.x:
		velocity.x = -3000
	elif lever.name == "rightlever":
		velocity.x = 0
	move_and_slide()

func _process(_delta):
	pass



func _on_rightlever_turned():
	if lever.name == "rightlever":
		lever.set_name("leftlever")
	else:
		lever.set_name("rightlever")
