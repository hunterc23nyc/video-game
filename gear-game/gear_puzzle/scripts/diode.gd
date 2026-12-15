extends Gear

@onready var input = $Input
@onready var output = $OutputRect

func refresh():
	if !spinning:
		for other_gear in output.get_overlapping_areas():
			other_gear.spinning = false

func return_connected_gears(checked_gears: Array[Gear]) -> Array[Gear]:
	var gears: Array[Gear] = checked_gears
	for other_gear in output.get_overlapping_areas():
		if (other_gear is Gear && gears.find(other_gear) == -1): 
			gears.append(other_gear)
			for other_other_gear in other_gear.return_connected_gears(gears):
				if (other_other_gear is Gear && gears.find(other_other_gear) == -1): 
					gears.append(other_other_gear)
	return gears
