class_name Puzzle
extends Node2D

var is_active = false
var pos: Vector2 
var bounds: Vector4 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = is_active

func in_bounds(point: Vector2) -> bool:
	return point.x >= bounds.x && point.x <= bounds.y && point.y >= bounds.z && point.y <= bounds.w
