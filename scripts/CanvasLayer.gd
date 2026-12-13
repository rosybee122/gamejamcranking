extends CanvasLayer
@onready var sprite : Node = $Sprite2D
@onready var title : Node = $title
@onready var paragraph : Node = $par
func _ready():
	if get_parent().dash:
		title.text = "ABILITY UNLOCKED : DASH"
		paragraph.text = "WHEN JUMPING A SECOND TIME IN THE AIR, YOU DASH IN ONE OF FOUR DIRECTIONS. CHOOSE WHICH DIRECTION USING ARROW KEYS OR WASD"
		sprite.frame = 0
	if get_parent().throw:
		paragraph.text = "YOU CAN THROW ITEMS. PRESS Q TO THROW AN ITEM. UNLESS ITS A BOX, THEN YOU PICKUP USING Q AND THROW USING A SECOND JUMP"
		title.text = "ABILITY UNLOCKED : THROW"
		sprite.frame = 1
func _on_button_pressed():
	self.visible = false
	get_tree().paused = false
