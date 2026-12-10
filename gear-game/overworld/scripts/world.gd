extends Node2D

var gear_puzzle = preload("res://gear_puzzle/scenes/gear_puzzle.tscn")
@onready var puzzles = $Puzzles
@onready var player = $player
@onready var inv_ui = $player/inv_ui
var open_puzzle: Puzzle
var is_puzzle_open = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	player.can_move = !is_puzzle_open
	if (is_puzzle_open):
		open_puzzle.global_position = player.position + open_puzzle.pos
	if (Input.is_action_just_pressed("open puzzle")):
		if (is_puzzle_open):
			get_tree().call_group("slots", "disable_selection")
			open_puzzle.queue_free()
			is_puzzle_open = false
			inv_ui.close()
		else:
			get_tree().call_group("slots", "enable_selection")
			open_puzzle = gear_puzzle.instantiate()
			open_puzzle.create_tilemap(Vector2i(11,8),3,1)
			open_puzzle.global_position = player.position + open_puzzle.pos
			puzzles.add_child(open_puzzle)
			is_puzzle_open = true
			inv_ui.open()
	if (Input.is_action_just_pressed("begin crafting")):
		if (is_puzzle_open):
			get_tree().call_group("slots", "disable_selection")
			open_puzzle.queue_free()
			is_puzzle_open = false
			inv_ui.close()
		else:
			get_tree().call_group("slots", "enable_selection")
			open_puzzle = gear_puzzle.instantiate()
			open_puzzle.create_tilemap(Vector2i(5,5),3,1)
			open_puzzle.global_position = player.position + open_puzzle.pos
			puzzles.add_child(open_puzzle)
			is_puzzle_open = true
			inv_ui.open()
