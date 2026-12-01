extends Puzzle

@onready var tilemap = $Tilemap
var drag_start = 0 # Identifies what the action was when dragging started. 0 = null, 1 = place, 2 = select, 3 = deselect
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pos = Vector2(-384,-260)
	bounds = Vector2(384,252)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("place gear")): place_gear()
	elif (Input.is_action_pressed("place gear")): drag_place_gear()
	if (Input.is_action_just_released("place gear")): drag_start = 0
	for child in tilemap.get_children():
		if (child.deleted):
			tilemap.set_cell(child.pos,-1,Vector2i.ZERO,1)
			child.queue_free()

		
func place_gear():
	if (in_bounds(get_global_mouse_position())):
		var pos = tilemap.local_to_map(get_local_mouse_position())
		var overlap = false
		for child in tilemap.get_children():
				if (child.position == tilemap.map_to_local(pos)):
					overlap = true
					if (child.selected): 
						if (!Input.is_action_pressed("select multiple")): 
							get_tree().call_group("objects", "deselect")
						child.deselect()
						drag_start = 3
					else: 
						if (!Input.is_action_pressed("select multiple")): 
							get_tree().call_group("objects", "deselect")
						child.select()
						drag_start = 2
		if (!overlap):
			for tile in tilemap.get_used_cells():
				if (tile == pos):
					overlap = true
					break
		if (!overlap):
			get_tree().call_group("objects", "deselect")
			place_on_tilemap(pos,2)

func place_on_tilemap(pos: Vector2i, id: int):
	tilemap.set_cell(pos,id,Vector2i.ZERO,1)
	drag_start = 1
		
func drag_place_gear():
	if (in_bounds(get_global_mouse_position())):
		var pos = tilemap.local_to_map(get_local_mouse_position())
		if (drag_start == 1): # If dragging to place
			var overlap = false
			for tile in tilemap.get_used_cells():
				if (tile == pos):
					overlap = true
					break
			if (!overlap):
				place_on_tilemap(pos,2)
		elif (drag_start == 2): # If dragging to select
			for object in tilemap.get_children(): # If attempting to place on another gear, don't place
				if (object.pos == pos): 
					object.select()
		elif (drag_start == 3):
			for object in tilemap.get_children(): # If attempting to place on another gear, don't place
				if (object.pos == pos): 
					object.deselect()
