extends Node2D
var bodyin : int = 0
@onready var sprite : Node = $Sprite2D2
var thebody : Node
var brokeone : bool = false
var beingheld : bool = false
@onready var timer : Node = $canmove
@onready var animation : Node = $AnimationPlayer
var targetdirection : int
var once : bool = false
var targetposition : Vector2
var beingthrown : bool = false
@onready var line : Node = $line
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("E") and not beingthrown:
		if bodyin > 0:
			if not beingheld:
				beingheld = true
				thebody.holdingsmth = true
				thebody.holding = true
				Music.up()
				thebody.imholding = sprite
			else:
				beingheld = false
				thebody.holding = false
				thebody.rightfreeze = false
				thebody.holdingsmth = false
				Music.ground()
				thebody.leftfreeze = false
		elif thebody:
			beingheld = false
			thebody.holding = false
			thebody.rightfreeze = false
			thebody.holdingsmth = false
			thebody.leftfreeze = false


	if beingthrown:
		if not once:
			targetdirection = thebody.sprite.scale.x
			targetposition = thebody.global_position
			once = true
		line.set_point_position(1,sprite.position + Vector2(0,17.5))
		sprite.global_position = sprite.global_position.move_toward((Vector2((targetposition.x * 20 * -targetdirection),sprite.global_position.y)), delta * 1200)
		if sprite.global_position.distance_to(global_position) > 600 and not brokeone:
			animation.play("break")
			thebody.colorshift.play("4th stage")
			Music.breakin()
			brokeone= true
			thebody.camerashake.stop()
			thebody.camerashake.play("camerashake")
			get_parent().get_child(0).play("break")
	if Input.is_action_just_pressed("Q") and beingheld:
		if thebody.throw:
			beingthrown = true
			Music.up()
			beingheld = false
			thebody.holding = false
			thebody.holdingsmth = false
			thebody.rightfreeze = false
			thebody.leftfreeze = false


	if beingheld:
		line.set_point_position(1,sprite.position + Vector2(0,17.5))
		if thebody.global_position.x > global_position.x:
			if not sprite.global_position.x == thebody.global_position.x +30:
				sprite.global_position = sprite.global_position.move_toward((Vector2(thebody.global_position.x + 30,sprite.global_position.y)), delta * 800)
			if sprite.global_position.distance_to(global_position) > 200:
				thebody.rightfreeze = true
			else:
				thebody.rightfreeze = false
		if thebody.global_position.x < global_position.x:
			if not sprite.global_position.x == thebody.global_position.x -30:
				sprite.global_position = sprite.global_position.move_toward((Vector2(thebody.global_position.x - 30,sprite.global_position.y)), delta * 800)
			if sprite.global_position.distance_to(global_position) > 200:
				thebody.leftfreeze = true
			else:
				thebody.leftfreeze = false
		if Input.is_action_just_pressed("JUMP"):
			beingheld = false
			thebody.rightfreeze = false
			thebody.leftfreeze = false
			thebody.holding = false
			thebody.holdingsmth = false
			timer.start()
			thebody.canmove = false
			if thebody.global_position.x > global_position.x:
				thebody.velocity.x = -15 * sprite.global_position.distance_to(global_position) 
				thebody.velocity.y = -400
			if thebody.global_position.x < global_position.x:
				thebody.velocity.x = 15 * sprite.global_position.distance_to(global_position) 
				thebody.velocity.y = -400
	elif not beingthrown:
		if not sprite.global_position.x == global_position.x:
			line.set_point_position(1,sprite.position + Vector2(0,17.5))
			sprite.global_position = sprite.global_position.move_toward((Vector2(global_position.x,sprite.global_position.y)), delta * 800)
			once = false
		else:
			line.set_point_position(1,Vector2(0,0))
func _on_area_2d_body_entered(body):
	if body.name == "PLAYER":
		bodyin += 1
		thebody = body


func _on_area_2d_body_exited(body):
	if body.name == "PLAYER":
		bodyin -= 1


func _on_canmove_timeout():
	thebody.canmove = true


func _on_animation_player_animation_finished(_anim_name):
	queue_free()


func _on_hit_body_entered(_body):
	beingthrown = false
	once = false
