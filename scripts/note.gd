extends CanvasLayer
@onready var pause : Node = $"../pause"
@onready var showtext : Node = $RichTextLabel
var whattext : Array 
var text : String 
var alphabet : Array = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"]
var noteshowing : bool = false
var done : bool = false
var secretending : bool = false
var number : int = 0
var canuget : bool 
var onedone : bool 
@onready var notes : Array = [$note1,$note2,$note3,$note4]
var fourdone : bool
@onready var timer : Node = $Timer
var twodone : bool 
var threedone : bool 

@onready var sparkles : Node = $CPUParticles2D
# Called when the node enters the scene tree for the first time.
func _ready():
	for i in notes:
		i.visible = false
		i.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if visible:
		for i in range(0,Informationholder.notes.size()):
			notes[i].visible = true
			notes[i].disabled = false

	if onedone and twodone and threedone and fourdone:
		secretending = true
	if number == 1 and onedone:
		sparkles.emitting = true
		sparkles.visible = true
	elif number == 2 and twodone:
		sparkles.emitting = true
		sparkles.visible = true
	elif number == 3 and threedone:
		sparkles.emitting = true
		sparkles.visible = true
	elif number == 4 and fourdone:
		sparkles.emitting = true
		sparkles.visible = true
	else:
		sparkles.emitting = false
		sparkles.visible = false
	if Input.is_action_just_pressed("TAB"):
		if self.visible:
			self.visible = false
			get_tree().paused = false
			Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN) 

	
func _on_back_pressed():
	self.visible = false
	pause.visible = true

func _on_note_pressed():
	noteshowing = true
	text = " SHOPPING LIST:
BUY A PACK OF EGGS
BUY SNACKS
BUY GEARS
BUY EQUIPMENT"
	whattext = text.split()
	number = 1
	_on_timer_timeout()
	timer.stop()
	timer.start()
func _on_note_2_pressed():
	noteshowing = true
	text = " PRETEND SOMETHING SOMEWHAT USEFUL IS HERE"
	whattext = text.split()
	number = 2
	_on_timer_timeout()
	timer.stop()
	timer.start()
func _on_note_3_pressed():
	noteshowing = true
	text = " PRETEND SOMETHING USEFUL IS HERE"
	whattext = text.split()
	number = 3
	_on_timer_timeout()
	timer.stop()
	timer.start()

func _on_timer_timeout():
	if noteshowing and visible and not done and not secretending:
		canuget = true
		var sample = text
		for i in whattext:
			if not Informationholder.letters.has(i):
				if sample.find(i):
					var random = randi_range(0,25)
					sample = sample.replace(i, alphabet[random])
					canuget = false
		showtext.text = sample
		if canuget:
			if number == 1:
				onedone = true
			elif number == 2:
				twodone = true
			elif number == 3:
				threedone = true
			elif number == 4:
				fourdone = true


func _on_note_4_pressed():
	noteshowing = true
	text = " PRETEND THE CRUCIAL INFORMATION IS HERE"
	whattext = text.split()
	number = 4
	_on_timer_timeout()
	timer.stop()
	timer.start()
