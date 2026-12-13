extends Node2D
@export var dash : bool
@export var throw : bool 
@onready var animation : Node = $AnimationPlayer2
var player : Node 
@onready var conti : Node = $AnimationPlayer
var exploding : bool = false
var lowering : bool = false
@onready var canvas : Node = $CanvasLayer
@export var camerazoom : float = 6
@export var shake : bool = false
@export var color : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	canvas.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if color:
		Music.breakin()
		player.colorshift.play("4th stage")
		color = false
	if shake:
		player.camerashake.stop()
		Music.breakin()
		player.camerashake.play("camerashake")
		shake = false
	if exploding:
		player.camerazoom = camerazoom
	if player and not exploding:
		player.velocity = Vector2(0,0)
		if not player.global_position.distance_to(global_position) < 5:
			player.global_position = player.global_position.move_toward(global_position, delta * 800)
		else:
			animation.play("EXPLODE")
			exploding = true
			conti.stop()
	if lowering:
		if not player.is_on_floor():
			player.velocity.y = 50
		else:
			player.velocity.y = 0
			player.canmove = true
			queue_free()


func _on_area_2d_body_entered(body):
	player = body
	player.canmove = false


func _on_animation_player_2_animation_finished(_anim_name):
	lowering = true
	if dash:
		player.dash = true
	if throw:
		player.throw = true
	canvas.visible = true
	get_tree().paused = true

