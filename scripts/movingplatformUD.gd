extends CharacterBody2D
@onready var right : bool
@onready var up : Vector2 = $up.global_position
@onready var down : Vector2 = $down.global_position
@onready var lever : Node = $uplever


# Called when the node enters the scene tree for the first time.
func _ready():
	$Timer.set_wait_time(up.distance_to(down)/3000)

func _physics_process(_delta):
	if lever.name == "uplever" and not global_position.y >= down.y:
		velocity.y = 3000
	elif lever.name == "uplever":
		velocity.y = 0
	if lever.name == "downlever" and not global_position.y <= up.y:
		velocity.y = -3000
	elif lever.name == "downlever":
		velocity.y = 0
	move_and_slide()

func _process(_delta):
	if lever.floater:
		if not lever.floating:
			if (lever.floater).global_position.y < up.y + 200 and lever.name == "uplever":
				lever.set_name("downlever")
				lever.turn.rotation = lever.turnamount
			if (lever.floater).global_position.y > down.y - 200 and lever.name == "downlever":
				lever.set_name("uplever")
				lever.turn.rotation = -lever.turnamount



func _on_rightlever_turned():
	if lever.name == "uplever":
		lever.set_name("downlever")
	else:
		lever.set_name("uplever")
