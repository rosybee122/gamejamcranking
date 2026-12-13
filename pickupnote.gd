extends Node2D
@export var note : int 
@onready var animation : Node = $AnimationPlayer
@onready var player : Node = $"../PLAYER"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_area_2d_body_entered(_body):
	if self.visible == true:
		Informationholder.notes.append(note)
		animation.play("poof")
		player.speaker.check = true
		player.notes._on_note_pressed()
		Music.collectin()
		player.notes.visible = true
		get_tree().paused = true
		


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "poof":
		queue_free()
