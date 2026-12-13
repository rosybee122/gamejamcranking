extends Node2D
@onready var menu : Node = $menu
@onready var main : Node = $main
@onready var jump : Node = $jump
@onready var hitground : Node = $hitground
@onready var brek : Node = $break
@onready var collect : Node = $collect
@onready var pushin : Node = $push
@onready var pushin2 : Node = $push2

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if pushin.get_playback_position() >= 0.2:
		pushin.stop()
	if pushin2.get_playback_position() >= 0.08:
		pushin2.stop()
	if get_tree().current_scene.name == "MENU":
		menu.set_process_mode(PROCESS_MODE_INHERIT)
		if not menu.is_playing():
			menu.play()
		main.set_process_mode(PROCESS_MODE_DISABLED)
	else:
		main.set_process_mode(PROCESS_MODE_INHERIT)
		if not main.is_playing():
			main.play()
		menu.set_process_mode(PROCESS_MODE_DISABLED)

func ground():
	hitground.pitch_scale = randf_range(0.9,1.05)
	hitground.play()

func up():
	jump.pitch_scale = randf_range(0.95,1.1)
	jump.play()

func breakin():
	brek.pitch_scale = randf_range(0.85,1)
	brek.play()

func collectin():
	collect.pitch_scale = randf_range(1,1.2)
	collect.play()
	
func pushing():
	if not pushin.is_playing():
		pushin.play()
		
func pushingdoor():
	if not pushin2.is_playing():
		pushin2.play()


