extends CanvasLayer
@onready var player : Node = get_parent()
@onready var notes : Node = $"../note"


# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN) 
	if get_parent().get_parent().name == "MENU":
		$Button2.disabled = true
		$Button2.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("TAB"):
		if self.visible == false:
			if get_tree().paused == false:
				self.visible = true
				get_tree().paused = true
		else:
			self.visible = false
			get_tree().paused = false
			Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN) 


func _on_button_pressed():
	self.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN) 
	get_tree().paused = false



func _on_button_2_pressed():
	get_tree().paused = false
	self.visible = false
	Informationholder.returntomenu = true
	Informationholder.saving()


func _on_button_3_pressed():
	self.visible = false
	notes.visible = true
