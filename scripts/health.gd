extends CanvasLayer
@onready var player : Node = get_parent()
var health : int = 3
@onready var thehearts : Array = [$Sprite2D,$Sprite2D/Sprite2D]
@onready var heartboss : Node = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not get_parent().get_parent().name == "MENU":
		for i in thehearts:
			if health == 3:
				i.set_region_rect(Rect2(0,0,90,30)) 
				heartboss.position = Vector2(142,621)
			elif health == 2:
				i.set_region_rect(Rect2(0,0,60,30)) 
				heartboss.position = Vector2(100,621)
			else:
				i.set_region_rect(Rect2(0,0,30,30))
				heartboss.position = Vector2(60,621)
	else:
		self.visible = false
		set_process_mode(PROCESS_MODE_DISABLED)

