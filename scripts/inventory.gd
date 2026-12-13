extends CanvasLayer
@onready var pause : Node = $"../pause"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("TAB"):
		if self.visible:
			self.visible = false
			get_tree().paused = false
			Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN) 

func _on_back_pressed():
	self.visible = false
	pause.visible = true
