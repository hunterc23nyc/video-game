extends TileMapLayer

@export var background: TileMapLayer
var size: Vector2i = Vector2i(0,0)
var inputs: Array[InputGear]
var outputs: Array[OutputGear]

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if (inputs.is_empty() && outputs.is_empty()): assign_gear_types()
	elif (inputs.is_empty() || outputs.is_empty()): print("Error: Either the inputs or outputs were not generated correctly!")
	
func create(size: Vector2i, inputs: int, outputs: int):
	self.size = size
	create_stage()
	create_and_distribute_inputs(inputs)
	create_outputs(outputs)

func create_stage():
	for x in size.x:
		for y in size.y:
			if (is_edge(x,y)):
				set_cell(Vector2i(x,y),1,Vector2i.ZERO,0)
			background.set_cell(Vector2i(x,y),1,Vector2i.ZERO,0)
func create_and_distribute_inputs(inputs: int):
	var c_length = size.x - 2
	var rl_length = size.y - 2
	var total_length = c_length + 2*rl_length
	match (inputs % 3):
		0:
			create_inputs(inputs/3,inputs/3)
func create_inputs(c_inputs: int, rl_inputs: int):
	var c_length = size.x - 2
	var c_start = c_length/2 + 1
	var rl_length = size.y - 2
	var rl_start = (rl_length+1)/2-rl_inputs+1
	if (rl_inputs > (rl_length+1)/2 || c_inputs > (c_length+1)/2):
		print("Error: Too many inputs on at least one side!")
	elif (c_length % 2 == 0 && c_inputs % 2 == 1):
		print("Error: Uneven input distribution!")
	else:
		for i in rl_inputs:
			add_input(Vector2i(size.x-1,rl_start+2*i))
			add_input(Vector2i(0,rl_start+2*i))
		var diff = c_inputs % 2 - 1
		for i in c_inputs:
			if (i % 2 == 0):
				if (c_length % 2 == 0):
					if (c_inputs <= c_length/3): diff = c_inputs % 2 + i/2 - 1
					add_input(Vector2i(c_start+i+diff+2,0))
					add_input(Vector2i(c_start-i-diff-3,0))
				else:
					if (c_inputs <= c_length/3): diff = c_inputs % 2 - i/2 - 1
					add_input(Vector2i(c_start+i-diff,0))
					add_input(Vector2i(c_start-i+diff,0))
func create_outputs(c_inputs: int):
	var c_length = size.x - 2
	var c_start = c_length/2 + 1
	if c_inputs > (c_length+1)/2:
		print("Error: Too many outputs on at least one side!")
	elif (c_length % 2 == 0 && c_inputs % 2 == 1):
		print("Error: Uneven output distribution!")
	else:
		var diff = c_inputs % 2 - 1
		for i in c_inputs:
			if (i % 2 == 0):
				if (c_length % 2 == 0):
					if (c_inputs <= c_length/3): diff = c_inputs % 2 + i/2 - 1
					add_output(Vector2i(c_start+i+diff+2,size.y-1))
					add_output(Vector2i(c_start-i-diff-3,size.y-1))
				else:
					if (c_inputs <= c_length/3): diff = c_inputs % 2 - i/2 - 1
					add_output(Vector2i(c_start+i-diff,size.y-1))
					add_output(Vector2i(c_start-i+diff,size.y-1))

func add_input(pos: Vector2i):
	set_cell(pos,3,Vector2i.ZERO,1)
func add_output(pos: Vector2i):
	set_cell(pos,4,Vector2i.ZERO,1)
func assign_gear_types():
	for gear in get_children():
		if (gear is InputGear):
			inputs.append(gear)
			if (gear.pos.x == size.x-1): gear.rotation_degrees = 90
			if (gear.pos.x == 0): gear.rotation_degrees = 270
		elif (gear is OutputGear):
			outputs.append(gear)
		
func is_edge(x: int, y: int) -> bool:
	return x == 0 || x == size.x-1 || y == 0 || y == size.y-1
