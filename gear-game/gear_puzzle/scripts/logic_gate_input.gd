class_name LogicGateInput
extends Gear


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spin_clockwise = (pos.x + pos.y) % 2 == 0
	if (spin_clockwise): rotation_speed = 2
	else: rotation_speed = -2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spinning = powered
	spin(delta)
	powered = false

func select(): pass

func deselect(): pass

func return_connected_gears(checked_gears: Array[Gear]) -> Array[Gear]:
	if (get_parent().powered): return get_parent().return_connected_gears(checked_gears)
	else: return []
