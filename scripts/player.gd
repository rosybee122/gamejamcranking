extends CharacterBody2D

var canjump : bool
var SPEED = 300.0
@onready var zoom : Node = $AnimationPlayer2
const JUMP_VELOCITY = -700
@onready var spritescale : float = 1
var cangooff : bool = false
@export var movedown : int 
@onready var composure : Node = $regaincompusure
var once : bool = true
var pushback : bool = false
@onready var notes : Node = $note
@onready var speaker : Node = $Speaker
var file : int = 0
@onready var collision : Node = $CollisionShape2D
@onready var droppedoff : Node = $droppedoff
@onready var pushtimer : Node = $pushback
@onready var isdashing : Node = $rudashin
@onready var sprite :Node = $Player
@onready var coyote : Node = $coyotetime
var boosted : bool = false
var jumping : bool = false
@onready var onfloor : Node = $onfloor
@onready var raycast : Node = $Player/RayCast2D
@onready var eyes : Node = $Player/Player2
@onready var animation : Node = $AnimationPlayer
signal changeworld
@export var floater : int = 0
var throw : bool
var dash : bool
@onready var actions : Node = $actions
var canhit : bool = false
@onready var background : Node = $"../background"
var sideways : bool = false
var imfloating : bool = false
@onready var colorshift : Node = $"../worldcolor"
@onready var spritescaley : float = 1
var zoomin : bool = false
var zoomout : bool = false
@onready var health : Node = $health
var direction : float 
@onready var camera : Node = $Camera2D
@export var camerazoom : float = 0.6
var flooron : bool = false
var dashonce : bool = false
@onready var dashtimer : Node = $dash
var holdingsmth : bool = false
@onready var exitleverdash : Node = $leverdash
var dashdirection : Vector2 
@export var canmove : bool = true
var diry : float
var imholding : Node
@export var worked : int = 0
var leftfreeze : bool = false
var rightfreeze : bool = false
var justjumped : bool = false
var dashing : bool = false
var justoff : bool = true
var holding : bool = false
var lastposition : Vector2 
@onready var camerashake : Node = $shake
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
func _ready():
	lastposition = global_position
	if get_parent().name == "MENU":
		camera.enabled = false
	zoomout = true
func _physics_process(delta):
	if canmove and not dashing and not pushback:
		if not is_on_floor():
			if cangooff:
				justoff = true
			velocity.y += gravity * delta * 1.5
			if canjump and once:
				coyote.start()
				once = false
		if is_on_floor():
			once = true
			dashonce = false
			if justoff:
				justoff = false
				actions.stop()
				cangooff = false
				droppedoff.start()
				actions.play("droppedon")
				Music.ground()
			canjump = true



		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
	diry = Input.get_axis("W","S")
	direction = Input.get_axis("A", "D")
	if not sideways:
		if direction > 0:
			sprite.scale.x = spritescale
		if direction < 0:
			sprite.scale.x = -spritescale
	else:
		var dir = Input.get_axis("W","S")
		if dir > 0:
			sprite.scale.x = spritescale
		if dir < 0:
			sprite.scale.x = -spritescale
	if canmove and not pushback:
		if direction:
			velocity.x = move_toward(velocity.x, direction * SPEED, SPEED/3)
			if velocity.x < 0 and leftfreeze:
				velocity.x = 0
			if velocity.x > 0 and rightfreeze:
				velocity.x = 0
			if is_on_floor():
				if not actions.current_animation == "droppedon":
					actions.play("walking")
		if not direction:
			velocity.x = move_toward(velocity.x, 0, SPEED/3)
			if is_on_floor():
				if not actions.current_animation == "droppedon":
					scale.y = spritescaley
					if actions.current_animation == "walking":
						actions.stop()
		if Input.is_action_just_pressed("JUMP") and not holding:
			if canjump or flooron:
				justjumped = true
				canjump = false
				Music.up()
				flooron = false
				if actions.current_animation == "walking":
					actions.stop()
				if not actions.current_animation == "jumping":
					actions.play("jumping")
				velocity.y = JUMP_VELOCITY
				jumping = true
			else:
				justjumped = false
				if justjumped and holdingsmth:
					Music.up()
				if dash and not dashonce:
					if not holdingsmth:
						Music.up()
						dashonce = true
						dashtimer.start()
						velocity = Vector2(0,0)
						dashdirection = Vector2(direction,diry)
						dashing = true
		if velocity.y > 0:
			jumping = false
		if Input.is_action_just_released("JUMP") and jumping:
			velocity.y *= 0.2
	if dashing and canmove:
		canhit = true
		if dashdirection:
			if dashdirection.x and not dashdirection.y:
				velocity.x = dashdirection.x * 900
			if dashdirection.y:
				velocity.y = dashdirection.y * 650
		if not dashdirection:
			velocity.x = sprite.scale.x * 900
	if not canmove:
		if not movedown == 0:
			velocity.y = movedown
	move_and_slide()

func _process(_delta):
	if is_on_floor() and onfloor.is_colliding():
		lastposition = global_position
	if diry > 0:
		dashtimer.set_wait_time(0.12)
	else:
		dashtimer.set_wait_time(0.08)

	if is_on_wall():
		pushback = false
	if flooron:
		justjumped = false
	if holding:
		SPEED = 150
	else:
		SPEED = 300
	if onfloor.is_colliding() or is_on_floor():
		flooron = true
	else:
		flooron = false
	if boosted:
		camerashake.play("camerashake")
		boosted = false
	if imfloating:
		collision.disabled = true
	else:
		collision.disabled = false
	camera.zoom = Vector2(camerazoom,camerazoom)
	if zoomin:
		zoom.play("zoomin")
		zoomin = false
	if zoomout:
		zoom.play("zoomout")
		zoomout = false
	if floater == 0 and worked == 0:
		worked = 1
		colorshift.play("basic")
	if floater == 1 and worked == 1:
		worked = 2
		colorshift.play("2nd stage")
		Music.breakin()
	if floater == 2 and worked == 2:
		worked = 3
		colorshift.play("3rd stage")
		Music.breakin()
	if floater == 3 and worked == 3:
		worked = 1
		colorshift.play("4th stage")
		Music.breakin()
	if not actions.current_animation == "walking":
		sprite.skew = 0
	if jumping:
		if actions.current_animation == "walking":
			actions.stop()
		if not actions.current_animation == "jumping":
			actions.play("jumping")
	if raycast.is_colliding() and is_on_floor():
		if not eyes.position.y <= -1:
			animation.play("lookup")
	if not is_on_floor():
		if not eyes.position.y >= 1:
			animation.play("lookdown")
	if not raycast.is_colliding() and is_on_floor():
		animation.stop()
		eyes.position.y = 0
	
func _on_coyotetime_timeout():
	canjump = false



func _on_animation_player_2_animation_finished(anim_name):
	if anim_name == "zoomin":
		if get_parent().name == "MENU":
			Informationholder.start()
		if health.health <= 0:
			Informationholder.savestart = true
			Informationholder.saving()


func _on_dash_timeout():
	if not pushback:
		if dashing:
			if dashdirection.y:
				velocity.y = -500
			else:
				velocity.y = -200
			dashing = false
		isdashing.start()


func _on_pushback_timeout():
	if pushback:
		if dashdirection.y:
			velocity.y = -600
		else:
			velocity.y = -200
		pushback = false
	



func _on_rudashin_timeout():
	if not pushback:
		canhit = false


func _on_pain_area_entered(area):
	if not area.get_parent().is_in_group("BOX"):
		canmove = false
		velocity = Vector2(0,0)
		colorshift.play("4th stage")
		Music.breakin()
		health.health -= 1
		composure.start()
		if not health.health <= 0:
			global_position = lastposition
		else:
			zoom.play("zoomin")
		camerashake.play("camerashake")


func _on_regaincompusure_timeout():
	canmove = true



func _on_leverdash_timeout():
	canmove = true


func _on_droppedoff_timeout():
	cangooff = true
