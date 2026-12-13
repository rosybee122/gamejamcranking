extends Node2D
@export var letter : String 
@onready var text : Node = $Marker2D/RichTextLabel
@onready var animation : Node = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready():
	text.set_text(letter)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_area_2d_body_entered(_body):
	if visible:
		Informationholder.letters.append(letter)
		animation.play("poof")
		Music.collectin()


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "poof":
		queue_free()
