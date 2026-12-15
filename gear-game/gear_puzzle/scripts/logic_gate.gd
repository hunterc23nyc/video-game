extends Gear

@onready var input1 = $Input1
@onready var input2 = $Input2
@onready var input3 = $Input3
var logic
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	logic = func(): return nand(input1.spinning, input2.spinning, input3.spinning)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spinning = logic.call()
	if (spinning): power()
	spin(delta)
	selection_box.visible = selected
	if (selected):
		if (Input.is_action_just_pressed("delete gear")):
			deleted = true
		if (Input.is_action_just_pressed("rotate gear")):
			rotation_degrees += 90
		if (Input.is_action_just_pressed("escape")):
			selected = false


func return_connected_gears(checked_gears: Array[Gear]) -> Array[Gear]:
	var gears: Array[Gear] = checked_gears
	for other_gear in get_overlapping_areas():
		if (other_gear is Gear && gears.find(other_gear) == -1): 
			gears.append(other_gear)
			for other_other_gear in other_gear.return_connected_gears(gears):
				if (other_other_gear is Gear && gears.find(other_other_gear) == -1): 
					gears.append(other_other_gear)
	return gears

func nand(x: bool, y: bool, z: bool) -> bool: 
	return !(x && y && z)

func nor(x: bool, y: bool, z: bool) -> bool:
	return !(x || y || z)
	
func power():
	var gears: Array[Gear] = [self]
	for other_gear in get_overlapping_areas():
		if (other_gear is Gear && gears.find(other_gear) == -1): 
			gears.append(other_gear)
			for other_other_gear in other_gear.return_connected_gears(gears):
				if (other_other_gear is Gear && gears.find(other_other_gear) == -1): 
					gears.append(other_other_gear)
	for gear in gears:
		gear.spinning = true
