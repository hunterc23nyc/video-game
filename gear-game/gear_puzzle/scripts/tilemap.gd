extends TileMapLayer

@export var background: TileMapLayer
@export var size: Vector2i
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_stage()
	create_inputs(1,5,1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func create_inputs(r_inputs: int, c_inputs: int, l_inputs: int):
	var rl_length = size.y - 2
	var c_length = size.x - 2
	if (r_inputs > rl_length || c_inputs > c_length || l_inputs > rl_length):
		print("Error: Too many inputs on at least one side!")
	elif (ugly_input_side(r_inputs,rl_length) || ugly_input_side(l_inputs,rl_length) || ugly_input_center(c_inputs,c_length)):
		print("Warning: On at least one side, the input distribution would be ugly!")
	else:
		var r_start = (rl_length + 1)/2 - (r_inputs + 1)/2 + 1
		for i in r_inputs:
			set_cell(Vector2i(size.x-1,r_start+(2*i)),2,Vector2i.ZERO,0)
		var l_start = (rl_length + 1)/2 - (l_inputs + 1)/2 + 1
		for i in l_inputs:
			set_cell(Vector2i(0,l_start+(2*i)),2,Vector2i.ZERO,0)
		var spacing = (c_length+1)/c_inputs
		var center_spacing = spacing
		if (c_length % 2 == 0 && spacing % 2 == 0): center_spacing += 1
		var c_start = (c_length + 1)/2 - (c_inputs + 1)/2 - 1
		if (c_length % 2 == 1): c_start += 2
		for i in c_inputs:
			if (c_inputs % 2 == 0 && c_inputs / 2 <= i):
				set_cell(Vector2i(c_start+center_spacing+(spacing*(i-1)),0),2,Vector2i.ZERO,0)
			else:
				set_cell(Vector2i(c_start+(spacing*i),0),2,Vector2i.ZERO,0)
	
func create_stage():
	for x in size.x:
		for y in size.y:
			if (is_edge(x,y)):
				set_cell(Vector2i(x,y),1,Vector2i.ZERO,0)
			background.set_cell(Vector2i(x,y),1,Vector2i.ZERO,0)
			
			
			
func is_edge(x: int, y: int) -> bool:
	return x == 0 || x == size.x-1 || y == 0 || y == size.y-1
	
func ugly_input_side(inputs: int, length: int) -> bool:
	if (length % 2 == 0):
		return inputs > length/2
	else:
		return inputs > length/2 + 1

func ugly_input_center(inputs: int, length: int) -> bool:
	if (inputs % 2 != length % 2): return true
	return false
