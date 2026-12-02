extends Gear

@onready var input1 = $Input1
@onready var input2 = $Input2
@onready var input3 = $Input3
var logic: Callable
var output = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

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
