extends Node2D
var bodyin : int = 0
var floating : bool = false
var floater : Node
@onready var turn : Node = $Sprite2D2
@onready var turnamount : float = turn.rotation
var rotated : int = 0
@onready var child : Node = $Sprite2D
@onready var explosion : Node= $EXPLODE
var canpress : bool = true
@onready var pull : Node = $yeahucanpull
signal TURNED
@onready var timer : Node = $Timer
@onready var respawnwhen : Node = $respawnwhen
@export var file : int


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if bodyin > 0 or floating:
		if Input.is_action_just_pressed("E") and not floater.holdingsmth:
			if not floating:
				if not floater.imfloating:
					if rotated == 0:
						Music.up()
						floating = true
			else:
				floating = false
				floater.floater = 0
				rotated = 0
				turn.rotation = turnamount
				floater.imfloating = false
				floater.canmove = true
				floater.canjump = false
				Music.ground()
				floater.flooron = false
				floater.rotation = 0
				floater.worked = 0
	else:
		floating = false
	if floating:
		floater.imfloating = true
		floater.dashonce = false
		floater.velocity = Vector2(0,0)
		if not floater.global_position == (child.global_position - Vector2(0,50)):
			floater.global_position = floater.global_position.move_toward((child.global_position - Vector2(0,50)), delta * 800)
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
		if not self.get_parent().name.begins_with("teleport"):
			floater.canmove = true
		floating = false
		rotated = 10
		explosion.play("explode")
		floater.rotation = 0
		floater.canjump = false
		floater.flooron = false
		floater.imfloating = false
		floater.velocity.y = -900
		Music.up()
		floater.actions.stop()
		floater.boosted = true
		emit_signal("TURNED")
		floater.actions.play("jumping")
		respawnwhen.start()
		if self.get_parent().name.begins_with("teleport"):
			if not file == 1:
				DirAccess.remove_absolute("user://SAVEFILE.save")
			floater.zoomin = true
	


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
		rotated = 0
		turn.rotation = turnamount
