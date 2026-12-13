extends Node2D
@onready var animation : Node = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	self.visible = true
	global_position = get_global_mouse_position()
	if Input.is_action_just_pressed("leftclick"):
		animation.play("click")
