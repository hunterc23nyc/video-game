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
			open_puzzle.queue_free()
			is_puzzle_open = false
			inv_ui.close()
		else:
			open_puzzle = gear_puzzle.instantiate()
			open_puzzle.global_position = player.position + open_puzzle.pos
			puzzles.add_child(open_puzzle)
			is_puzzle_open = true
			inv_ui.open()
