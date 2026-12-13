extends ShapeCast2D
@export var stopwhere : Vector2
var collider : Node
var stopped : bool = false
@onready var limit : Vector2 = $Marker2D.global_position

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if is_colliding():
		if not stopped:
			collider = get_collider(0).get_parent()
			if stopwhere.x == -1:
				collider.set_limit(SIDE_LEFT, limit.x)
			if stopwhere.x == 1:
				collider.set_limit(SIDE_RIGHT, limit.x)
			if stopwhere.y == -1:
				collider.set_limit(SIDE_TOP, limit.y)
			if stopwhere.y == 1:
				collider.set_limit(SIDE_BOTTOM, limit.y)
			stopped = true
	else:
		if collider:
			if stopped:
				if stopwhere.x == -1:
					collider.set_limit(SIDE_LEFT, -10000000)
				if stopwhere.x == 1:
					collider.set_limit(SIDE_RIGHT, 10000000)
				if stopwhere.y == -1:
					collider.set_limit(SIDE_TOP, -10000000)
				if stopwhere.y == 1:
					collider.set_limit(SIDE_BOTTOM, 10000000)
			stopped = false

