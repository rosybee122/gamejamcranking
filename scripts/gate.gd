extends Node2D
var opened : bool = false
var open : bool = false
var forever : bool = false
@onready var animation : Node = $AnimationPlayer
@onready var sparks : Node = $sparks
var gears : Array 
var buttons : Array
var animationplaying : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	for i in get_children():
		if i.name.begins_with("gear"):
			gears.append(i)
		if i.name.begins_with("BUTTON"):
			buttons.append(i)
	if forever and not opened:
		animation.play("open")
		opened = true
		for gear in gears:
			gear.sparkle.emitting = true
		for button in buttons:
			button.sparks.emitting = true
			button.forever = true
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if animationplaying:
		Music.pushingdoor()
	if forever:
		if not sparks.emitting:
			sparks.emitting = true
			if self.name.begins_with("left"):
				for gear in gears:
					gear.animation.play("LEFTDONE")
			if self.name.begins_with("right"):
				for gear in gears:
					gear.animation.play("RIGHTDONE")
	if not forever:
		for button in buttons:
			if button.open:
				open = true
			else:
				open = false
				break
		for button in buttons:
			if button.forever:
				forever = true
			else:
				forever = false
				break
	if open and not opened and not forever:
		opened = true
		animation.play("open")
		animationplaying = true
		if self.name.begins_with("left"):
			for gear in gears:
				gear.animation.play("leftdoor")
		if self.name.begins_with("right"):
			for gear in gears:
				gear.animation.play("rightdoor")
	if not open and opened and not forever:
		opened = false
		animation.play("close")
		animationplaying = true
		if self.name.begins_with("right"):
			for gear in gears:
				gear.animation.play("leftdoor")
		if self.name.begins_with("left"):
			for gear in gears:
				gear.animation.play("rightdoor")
	if forever and not opened:
		animation.play("open")
		opened = true


func _on_animation_player_animation_finished(_anim_name):
	animationplaying = false
