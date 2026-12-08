class_name OutputGear
extends Gear

var output: Callable
var just_activated: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	output = func(): print("yuh")
	super._ready()

func _process(delta: float) -> void:
	super._process(delta)
	if (spinning): output.call()
