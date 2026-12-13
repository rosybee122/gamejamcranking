extends CanvasLayer
var doonce : Array = [false,false,false,false,false,false]
@onready var player : Node = get_parent()
var sequence : int = 0
var once : bool = false
var part : int = 0
var check : bool = false
@onready var text : Node = $Node2D/RichTextLabel
@onready var animation : Node = $AnimationPlayer
var doingsequence : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	if not Informationholder.scenes == []:
		if player.get_parent().name == "world5" and Informationholder.scenes[1] == false:
			part = 2
			doingsequence = true
			sequence = 1
		if player.get_parent().name == "world5" and Informationholder.scenes[2]:
			player.emit_signal("changeworld")
		if player.get_parent().name == "world11" and Informationholder.scenes[3]:
			player.emit_signal("changeworld")
	else:
		if player.get_parent().name == "world0":
			part = 1
			doingsequence = true
			sequence = 1
			Informationholder.scenes = doonce


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if check:
		Informationholder.scenes = doonce
		if player.get_parent().name == "world5" and not Informationholder.scenes[2]:
			part = 3
			doingsequence = true
			sequence = 1
			check = false
		if player.get_parent().name == "world11" and not Informationholder.scenes[3]:
			part = 4
			doingsequence = true
			sequence = 1
			check = false
	if doingsequence:
		if Input.is_action_just_pressed("JUMP"):
			sequence += 1
		player.canmove = false
		player.velocity = Vector2(0,0)
		if part == 1:
			if sequence == 1:
				if not once:
					animation.play("begin")
					once = true
				text.text = "Hello, you're finally awake."
			if sequence == 2:
				text.text = "You are here today to find notes about the actions taking place in this location."
			if sequence == 3:
				text.text = "You will not leave until you discover the details we need."
			if sequence == 4:
				text.text = "If you do well, you may be rewarded."
			if sequence == 5:
				text.text = "..."
			if sequence == 6:
				text.text = "Get going."
			if sequence == 7:
				animation.play("end")
				doingsequence = false
				sequence = 0 
				player.canmove = true
				doonce[0] = true
				once = false
				Informationholder.scenes = doonce
				part = 0
		if part == 2:
			if sequence == 1:
				if not once:
					animation.play("begin")
					once = true
				text.text = "There! You found one."
			if sequence == 2:
				text.text = "Grab it."
			if sequence == 3:
				animation.play("end")
				doingsequence = false
				sequence = 0 
				player.canmove = true
				doonce[1] = true
				once = false
				Informationholder.scenes = doonce
				part = 0
		if part == 3:
			if sequence == 1:
				if not once:
					animation.play("begin")
					once = true
				text.text = "Oh, thats completely useless."
			if sequence == 2:
				text.text = "..."
			if sequence == 3:
				text.text = "You cant read it?"
			if sequence == 4:
				once = false
				text.text = "...That makes things easier."
			if sequence == 5:
				text.text = "Here, I've unlocked a path forward for you."
				if not once:
					once = true
					player.emit_signal("changeworld")
			if sequence == 6:
				animation.play("end")
				doingsequence = false
				sequence = 0 
				player.canmove = true
				once = false
				doonce[2] = true
				Informationholder.scenes = doonce
				part = 0
		if part == 4:
			if sequence == 1:
				if not once:
					animation.play("begin")
					once = true
				text.text = "This is somewhat-useful"
			if sequence == 2:
				text.text = "Good job."
				once = false
			if sequence == 3:
				text.text = "Take this."
				if not once:
					player.emit_signal("changeworld")
					once = true
			if sequence == 4:
				animation.play("end")
				doingsequence = false
				sequence = 0 
				player.canmove = true
				doonce[3] = true
				once = false
				Informationholder.scenes = doonce
				part = 0

