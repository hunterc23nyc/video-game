class_name Puzzle
extends Node2D

var is_active = false
var pos: Vector2 # The position of the upper right corner of the puzzle relative to the player on the screen
var bounds: Vector2 # The position of the lower left corner of the puzzle relative to the player on the screen
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = is_active

func in_bounds(point: Vector2) -> bool:
	return pos.x <= point.x && pos.y <= point.y && point.x <= bounds.x && point.y <= bounds.y
