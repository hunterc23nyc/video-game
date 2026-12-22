class_name OutputGear
extends Gear

var output: Callable
var powered: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	output = func(): print("yuh")
	super._ready()
	

func _process(delta: float) -> void:
	powered = spinning
	super._process(delta)
	if (spinning): output.call()
