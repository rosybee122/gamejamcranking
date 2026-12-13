extends Node2D
@onready var setting1 : Node = $Node
@onready var setting2 : Node = $Node2

# Called when the node enters the scene tree for the first time.
func _ready():
	if FileAccess.file_exists("user://SAVEFILE.save"):
		setting1.visible = false
		setting1.set_process_mode(PROCESS_MODE_DISABLED)
		setting2.visible = true
		setting2.set_process_mode(PROCESS_MODE_INHERIT)
	else:
		setting1.visible = true
		setting1.set_process_mode(PROCESS_MODE_INHERIT)
		setting2.visible = false
		setting2.set_process_mode(PROCESS_MODE_DISABLED)

