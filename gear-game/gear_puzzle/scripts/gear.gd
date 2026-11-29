class_name Gear
extends Area2D
#Sprite
@onready var sprite = $AnimatedSprite2D
@onready var selection_box = $SelectionRect
var spin_clockwise: bool
# Power
var powered = false # Whether the gear has been powered this frame.
var spinning = false # If this gear is spinning.
var rotation_speed: int # This gear's rotation speed. Should be the inverse of rotation speeds of adjacent gears.
# Selection
@export var unbreakable: bool # If this gear can be destroyed by clicking.
var selected = false # If this gear is selected.
var deleted = false
# Other
var pos: Vector2i

func _ready():
	add_to_group("objects")
	pos = get_parent().local_to_map(position)
	spin_clockwise = (pos.x + pos.y) % 2 == 0
	if (spin_clockwise): rotation_speed = 2
	else: rotation_speed = -2
	
func _process(delta: float) -> void:
	spinning = powered
	spin(delta)
	selection_box.visible = selected
	if (selected):
		if (Input.is_action_just_pressed("delete gear")):
			deleted = true
		if (Input.is_action_just_pressed("rotate gear")):
			rotation_degrees += 90
		if (Input.is_action_just_pressed("escape")):
			selected = false
	if (spinning && rotation_speed == 0): refresh()
	powered = false

func refresh():
	if !spinning:
		for other_gear in get_overlapping_areas():
			other_gear.spinning = false

func select():
	if (!unbreakable): 
		selected = true

func deselect():
	selected = false

func spin(delta: float):
	if (spinning):
		if (spin_clockwise): 
			sprite.play("clockwise")
		else: 
			sprite.play("counterclockwise")
		sprite.rotate(rotation_speed*delta)
	else:
		sprite.play("idle")
	
func return_connected_gears(checked_gears: Array[Gear]) -> Array[Gear]:
	var gears: Array[Gear] = checked_gears
	for other_gear in get_overlapping_areas():
		if (other_gear is Gear && gears.find(other_gear) == -1): 
			gears.append(other_gear)
			for other_other_gear in other_gear.return_connected_gears(gears):
				if (other_other_gear is Gear && gears.find(other_other_gear) == -1): 
					gears.append(other_other_gear)
	return gears
