extends Puzzle

@onready var tilemap = $Tilemap
@onready var background = $Background
var drag_start = 0 # 0 = null, 1 = place, 2 = select, 3 = deselect
var item_slot: InvSlot


signal save_scene(bin_array: Array[String])

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("place gear")): place_gear()
	elif (Input.is_action_pressed("place gear")): drag_place_gear()
	if (Input.is_action_just_released("place gear")): drag_start = 0
	for child in tilemap.get_children():
		if (child.deleted):
			tilemap.set_cell(child.pos,-1,Vector2i.ZERO,1)
			item_slot.amount += 1
			child.queue_free()
		
func place_gear():
	if (in_bounds(get_local_mouse_position())):
		var pos = tilemap.local_to_map(get_local_mouse_position())
		var overlap = false
		for child in tilemap.get_children():
				if (child.position == tilemap.map_to_local(pos)):
					overlap = true
					if (child.selected): 
						if (!Input.is_action_pressed("select multiple")): 
							get_tree().call_group("gears", "deselect")
						child.deselect()
						drag_start = 3
					else: 
						if (!Input.is_action_pressed("select multiple")): 
							get_tree().call_group("gears", "deselect")
						child.select()
						drag_start = 2
		if (!overlap):
			for tile in tilemap.get_used_cells():
				if (tile == pos):
					overlap = true
					break
		if (!overlap):
			get_tree().call_group("gears", "deselect")
			place_on_tilemap(pos)

func place_on_tilemap(pos: Vector2i):
	if (item_slot != null && item_slot.item != null):
		tilemap.set_cell(pos,item_slot.item.id,Vector2i.ZERO,1)
		item_slot.amount -= 1
		drag_start = 1
		
func drag_place_gear():
	if (in_bounds(get_local_mouse_position())):
		var pos = tilemap.local_to_map(get_local_mouse_position())
		if (drag_start == 1):
			var overlap = false
			for tile in tilemap.get_used_cells():
				if (tile == pos):
					overlap = true
					break
			if (!overlap):
				place_on_tilemap(pos)
		elif (drag_start == 2):
			for object in tilemap.get_children():
				if (object.pos == pos): 
					object.select()
		elif (drag_start == 3):
			for object in tilemap.get_children():
				if (object.pos == pos): 
					object.deselect()

func select_item(inv_slot: InvSlot):
	item_slot = inv_slot

func create_tilemap(size: Vector2i, inputs: int, outputs: int):
	if not is_inside_tree():
		await self.ready
	tilemap.create(size,inputs,outputs)
	bounds = size*64
	pos = Vector2(-bounds.x/2,-bounds.y/2)
	

func _on_submit(bin_array: Array[String]) -> void:
	pass

func input_bin_array() -> Array[String]:
	var inputs = tilemap.inputs
	var table: Array[String]
	for i in pow(2,inputs.size()):
		table.append("")
	for y in inputs.size():
		var denominator = pow(2,inputs.size()-y-1)
		for x in table.size():
			table[x] += str((ceili((x+1)/denominator) + 1) % 2)
	return table
	
func output_bin_array() -> Array[String]:
	var inputs = tilemap.inputs
	var outputs = tilemap.outputs
	var table: Array[String]
	var input_array = input_bin_array()
	for i in outputs:
		table.append("")
	for y in input_array.size():
		var row = input_array[y].split("")
		for x in row.size():
			inputs[x].spinning = row[x] == "1"
		await get_tree().create_timer(get_process_delta_time()).timeout
		for i in outputs.size():
			if (outputs[i].powered): table[i] += "1"
			else: table[i] += "0"
	return table

func _on_button_pressed() -> void:
	var bin_array = await output_bin_array()
	print(bin_array)
	save_scene.emit(bin_array)
