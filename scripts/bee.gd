extends CharacterBody2D
var SPEED = 70
var targetpos : Vector2
var moving : bool = false
var bodyin : int = 0
var thebody : Node
@onready var sprite : Node = $Sprite2D
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _process(_delta):
		
	if bodyin > 0:
		if thebody.canhit:
			SPEED = 120
			$AnimationPlayer.play("die")
			
func _physics_process(delta):
	if not moving:
		var x = randi_range(-200,200)
		var y = randi_range(-200,200)
		targetpos = Vector2(x,y) + self.global_position
		if targetpos.x > global_position.x:
			sprite.scale.x = 1
		else:
			sprite.scale.x = -1
		moving = true
	if moving:
		if not global_position == targetpos:
			global_position = global_position.move_toward(targetpos,delta*SPEED)
		else:
			moving = false
	
	move_and_slide()


func _on_area_2d_body_entered(body):
	thebody = body
	bodyin += 1



func _on_area_2d_body_exited(_body):
	bodyin -= 1

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "die":
		queue_free()
