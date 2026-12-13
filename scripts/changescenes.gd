extends Node2D
@export var tolevel : int 
var bodyin : Node
@onready var marker : Node = $Marker2D
@onready var goto : Vector2 = $sentto.global_position
# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if bodyin:
		if not bodyin.is_on_floor():
			bodyin.velocity.y = 500
		elif name.begins_with("left"):
			if not bodyin.global_position.x < marker.global_position.x:
				bodyin.velocity.x = -300
			else:
				bodyin.velocity.x = 0
				Informationholder.scenechange()
				Informationholder.changeto = tolevel
		else:
			if not bodyin.global_position.x > marker.global_position.x:
				bodyin.velocity.x = 300
			else:
				bodyin.velocity.x = 0
				Informationholder.scenechange()
				Informationholder.changeto = tolevel

func _on_area_2d_body_entered(body):
	Informationholder.changeto = tolevel
	bodyin = body
	bodyin.zoomin = true
	bodyin.canmove = false


