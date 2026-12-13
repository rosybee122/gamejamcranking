extends Node2D
var bodyin : int = 0
var floating : bool = false
var floater : Node
@onready var turn : Node = $Sprite2D2
@onready var turnamount : float = turn.rotation
var rotated : int = 0
@onready var child : Node = $Sprite2D
@onready var brk : Node = $"../AnimationPlayer"
@onready var timeroff : Node = $"../Timer"
var target : Vector2
@onready var explosion : Node= $EXPLODE
@export var facingleft : bool 
var canpress : bool = true
@onready var pull : Node = $yeahucanpull
signal TURNED
@onready var timer : Node = $Timer
@onready var respawnwhen : Node = $respawnwhen
var zooming : bool = false


# Called when the node enters the scene tree for the first time.
func _ready():
	for i in get_tree().get_nodes_in_group("PLAYER"):
		floater = i
	if name == "uplever":
		turn.rotation = -turnamount
	else:
		turn.rotation = turnamount

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if bodyin > 0 or floating:
		if Input.is_action_just_pressed("E") and not floater.holdingsmth:
			if not floating:
				if not floater.imfloating:
					if rotated == 0:
						Music.up()
						floating = true
			elif not zooming:
				floating = false
				floater.floater = 0
				rotated = 0
				if name == "uplever":
					turn.rotation = -turnamount
				else:
					turn.rotation = turnamount
				floater.canmove = true
				floater.sideways = false
				Music.ground()
				floater.imfloating = false
				floater.canjump = false
				floater.flooron = false
				floater.rotation = 0
				floater.worked = 0
	else:
		floating = false
	if floating:
		floater.dashonce = false
		floater.sideways = true
		if floater.rotation == 0:
			if facingleft:
				target = Vector2(50,0)
				floater.rotation = -1.55
			else:
				target = Vector2(-50,0)
				floater.rotation = 1.55
		floater.imfloating = true
		floater.velocity = Vector2(0,0)
		if not floater.global_position == (child.global_position - target):
			if rotated < 3:
				floater.global_position = floater.global_position.move_toward((child.global_position - target), delta * 800)
			else:
				floater.global_position = floater.global_position.move_toward((child.global_position - target), delta * 3000)
		else:
			if self.name.begins_with("down") and Input.is_action_pressed("W"):
				pull.play("pull")
				if Input.is_action_just_pressed("JUMP") and canpress:
					canpress = false
					timer.start()
					if rotated < 3:
						turn.rotation -= 0.5
						rotated += 1
						floater.floater += 1
						floater.rotation -= 2.1
			if self.name.begins_with("up") and Input.is_action_pressed("S"):
				pull.play("pull")
				if Input.is_action_just_pressed("JUMP") and canpress:
					canpress = false
					timer.start()
					if not rotated == 3:
						turn.rotation += 0.5
						rotated += 1
						floater.floater += 1
						floater.rotation += 2.1
		floater.canjump = false
		floater.flooron = false
		floater.canmove = false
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
		if name == "uplever":
			turn.rotation = -turnamount
		else:
			turn.rotation = turnamount


func timeer():
	floating = false
	floater.canmove = true
	explosion.play("explodesideways")
	brk.play("break")
	floater.rotation = 0
	Music.up()
	zooming = false
	floater.sideways = false
	floater.boosted = true
	floater.imfloating = false
	if not name == "uplever":
		floater.velocity.y = -850
	else:
		floater.velocity.y = -400
	floater.velocity.x = -600
	floater.actions.stop()
	floater.actions.play("jumping")
	respawnwhen.start()
