extends CharacterBody2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var thebody : Node
var SPEED : float = 200
@onready var sprite : Node = $Sprite2D
@onready var animation : Node = $explode
@onready var timer : Node = $Timer
@onready var collision : Node = $CollisionShape2D
var holding : bool = false
var exploded : bool = false
var beingthrown : bool = false
var bodyin : int = 0
@onready var shapecast : Node = $ShapeCast2D
var once : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	var number =  randi_range(0,20)
	if number == 2:
		sprite.frame = 1

func _physics_process(delta):
	if not exploded:
		if holding:
			if Input.is_action_just_pressed("JUMP") and not thebody.justjumped:
				beingthrown = true
				thebody.holdingsmth = false
				holding = false
				velocity.x = thebody.direction * SPEED * 9
				if thebody.diry > 0:
					var lastpos = thebody.global_position
					thebody.global_position = global_position
					global_position = lastpos
				velocity.y = thebody.diry * SPEED * 9
			global_position = global_position.move_toward(thebody.global_position - Vector2(0,50), delta * 1000)
			set_collision_mask_value(1, false)
			set_collision_mask_value(6, false)
			set_collision_mask_value(8, false)
			set_collision_layer_value(1, false)
			set_collision_layer_value(6, false)
			set_collision_layer_value(8, false)
		else:
			set_collision_mask_value(1, true)
			set_collision_mask_value(6, true)
			set_collision_mask_value(8, true)
			set_collision_layer_value(1, true)
			set_collision_layer_value(6, true)
			set_collision_layer_value(8, true)
	if not exploded and not holding and not beingthrown:
		once = false
		if not is_on_floor():
			velocity.y += gravity * delta * 1.5
		if bodyin > 0:
			if thebody.is_on_wall():
				Music.pushing()
				if thebody.direction < 0:
					velocity.x = -SPEED
				elif thebody.direction > 0:
					velocity.x = SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, 10)
		else:
			velocity.x = move_toward(velocity.x, 0, 10)
	if beingthrown:
		if not once:
			timer.start()
			once = true
		if not velocity.x == 0:
			velocity.x *= 0.9
		if not velocity.y == 0:
			velocity.y *= 0.9

	move_and_slide()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if velocity.x > 0:
		shapecast.target_position = Vector2(30,0)
	elif velocity.x < 0:
		shapecast.target_position = Vector2(-30,0)
	else:
		shapecast.target_position = Vector2(0,0)
	if shapecast.is_colliding():
		for i in range(0,shapecast.get_collision_count()):
			var collider = shapecast.get_collider(i)
			if not collider.bodyin > 0:
				if collider.global_position.x > global_position.x:
					collider.velocity.x = SPEED * 1.5
				else:
					collider.velocity.x = -SPEED * 1.5
	if bodyin > 0:
		if thebody.dashing and not exploded:
			if not thebody.dashdirection.y:
				thebody.velocity.x = thebody.sprite.scale.x * -500
				thebody.velocity.y = -400
			else:
				thebody.velocity.y = -800
			thebody.dashing = false
			thebody.colorshift.play("4th stage")
			thebody.pushback = true 
			thebody.dashonce = false
			thebody.canjump = false
			thebody.flooron = false
			thebody.pushtimer.start()
			animation.play("explode")
			thebody.camerashake.stop()
			thebody.camerashake.play("camerashake")
			exploded = true
		if thebody.throw and not thebody.holding and not thebody.holdingsmth and not beingthrown:
			if Input.is_action_just_pressed("Q"):
				Music.up()
				thebody.holdingsmth = true
				holding = true
	else:
		if holding:
			thebody.holdingsmth = false
			holding = false

		
		


func _on_area_2d_body_entered(body):
	if body.name == "PLAYER":
		thebody = body
		bodyin += 1

func _on_area_2d_body_exited(body):
	if body.name == "PLAYER":
		bodyin -= 1


func _on_explode_animation_finished(_anim_name):
	queue_free()



func _on_area_2d_2_area_entered(area):
	if not area.get_parent().name == "PLAYER":
		beingthrown = false


func _on_timer_timeout():
	once = false
	beingthrown = false


func _on_area_2d_3_area_entered(area):
	if not area.get_parent() is CharacterBody2D:
		queue_free()
