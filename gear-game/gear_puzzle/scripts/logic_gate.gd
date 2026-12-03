extends Gear

@onready var input1 = $Input1
@onready var input2 = $Input2
@onready var input3 = $Input3
var logic: Callable
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	logic = func(): not2()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	powered = logic.call()
	print(input1.powered)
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

func and2() -> bool:
	return input1.powered && input3.powered
	
func and3() -> bool:
	return input1.powered && input2.powered && input3.powered
	
func or2() -> bool:
	return input1.powered || input3.powered
	
func or3() -> bool:
	return input1.powered || input2.powered || input3.powered
	
func not2() -> bool:
	return !input2.powered
