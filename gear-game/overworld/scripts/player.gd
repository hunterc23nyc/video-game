extends CharacterBody2D

@export var inv: Inv
const SPEED = 300.0
var can_move = true


func _physics_process(delta):
		if (can_move):
			var direction = Input.get_vector("left", "right", "up", "down")
			velocity = direction * SPEED
			move_and_slide()
		
func player():
	pass
	
func collect(item):
	inv.insert(item)

func item_update(new: InvItem, original: InvItem):
	inv.drag_data_update(new,original)

func make_inv():
	for i in range(inv.slots.size()):
		if inv.slots[i] == null:
			inv.slots[i] = InvSlot.new()
	ResourceSaver.save(inv, "res://inventory/player_inventory.tres")
