extends Node2D
var bodyin : int = 0
var floating : bool = false
var floater : Node
@onready var turn : Node = $Sprite2D2
@onready var turnamount : float = turn.rotation
var rotated : int = 0
@onready var child : Node = $Sprite2D
@onready var platform : Node = $".."
@onready var brk : Node = $"../AnimationPlayer"
@onready var timeroff : Node = $"../Timer"
@onready var explosion : Node= $EXPLODE
var canpress : bool = true
@onready var pull : Node = $yeahucanpull
signal TURNED
@onready var timer : Node = $Timer
@onready var respawnwhen : Node = $respawnwhen
@onready var r : float = $"../right".global_position.x
@onready var l : float = $"../left".global_position.x 
var zooming : bool = false


# Called when the node enters the scene tree for the first time.
func _ready():
	for i in get_tree().get_nodes_in_group("PLAYER"):
		floater = i
	if name == "leftlever":
		turn.rotation = -turnamount
	else:
		turn.rotation = turnamount


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if floater and not floating:
		if floater.global_position.x > r - 200 and name == "rightlever":
			turn.rotation = -turnamount
			set_name("leftlever")
		if floater.global_position.x < l + 200 and name == "leftlever":
			turn.rotation = turnamount
			set_name("rightlever")
	if bodyin > 0 or floating:
		if Input.is_action_just_pressed("E") and not floater.holdingsmth:
			if not floating:
				if not floater.imfloating:
					if rotated == 0:
						floating = true
						Music.up()
			elif not zooming:
				floating = false
				floater.floater = 0
				rotated = 0
				if name == "leftlever":
					turn.rotation = -turnamount
				else:
					turn.rotation = turnamount
				floater.canmove = true
				floater.imfloating = false
				floater.rotation = 0
				floater.canjump = false
				Music.ground()
				floater.flooron = false
				floater.worked = 0
	else:
		floating = false
	if floating:
		floater.canjump = false
		floater.flooron = false
		floater.dashonce = false
		floater.imfloating = true
		floater.velocity = Vector2(0,0)
		if not floater.global_position == (child.global_position - Vector2(0,50)):
			if rotated < 3:
				floater.global_position = floater.global_position.move_toward((child.global_position - Vector2(0,50)), delta * 800)
			else:
				floater.global_position = floater.global_position.move_toward((child.global_position - Vector2(0,50)), delta * 3000)
		else:
			if self.name.begins_with("right") and Input.is_action_pressed("A"):
				pull.play("pull")
				if Input.is_action_just_pressed("JUMP") and canpress:
					canpress = false
					timer.start()
					if rotated < 3:
						turn.rotation -= 0.5
						rotated += 1
						floater.floater += 1
						floater.rotation -= 2.1
			if self.name.begins_with("left") and Input.is_action_pressed("D"):
				pull.play("pull")
				if Input.is_action_just_pressed("JUMP") and canpress:
					canpress = false
					timer.start()
					if not rotated == 3:
						turn.rotation += 0.5
						rotated += 1
						floater.floater += 1
						floater.rotation += 2.1

		floater.canmove = false
		floater.canjump = false
		floater.jumping = false
	if rotated == 3:
		emit_signal("TURNED")
		zooming = true
		rotated = 10
		timeroff.start()

	


func _on_area_2d_body_entered(body):
	floater = body
	bodyin += 1


func _on_area_2d_body_exited(_body):
	bodyin -= 1


func _on_timer_timeout():
	canpress = true


func _on_respawnwhen_timeout():
	if not floating:
		rotated = 0
		floating = false
		explosion.play("RESET")
		brk.play("return")
		if name == "leftlever":
			turn.rotation = -turnamount
		else:
			turn.rotation = turnamount


func timeer():
	floating = false
	floater.canmove = true
	explosion.play("explode")
	brk.play("break")
	floater.rotation = 0
	Music.up()
	zooming = false
	floater.boosted = true
	floater.imfloating = false
	if name == "leftlever":
		floater.velocity.x = 1000
	else:
		floater.velocity.x = -1000
	floater.velocity.y = -700
	floater.actions.stop()
	floater.actions.play("jumping")
	respawnwhen.start()
