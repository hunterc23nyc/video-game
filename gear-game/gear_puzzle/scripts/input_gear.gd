class_name InputGear
extends Gear


func _ready():
	super._ready()
	spinning = true
	
func _process(delta: float) -> void:
	spin(delta)
	selection_box.visible = selected
	if (selected):
		if (Input.is_action_just_pressed("delete gear")):
			queue_free()
		if (Input.is_action_just_pressed("rotate gear")):
			rotation_degrees += 90
		if (Input.is_action_just_pressed("escape")):
			selected = false
	power()

func refresh():
	pass

func power():
	var gears: Array[Gear] = [self]
	for other_gear in get_overlapping_areas():
		if (other_gear is Gear && gears.find(other_gear) == -1): 
			gears.append(other_gear)
			for other_other_gear in other_gear.return_connected_gears(gears):
				if (other_other_gear is Gear && gears.find(other_other_gear) == -1): 
					gears.append(other_other_gear)
	for gear in gears:
		if (gear != self && spinning): gear.spinning = true
		
func return_connected_gears(_checked_gears: Array[Gear]):
	return []
