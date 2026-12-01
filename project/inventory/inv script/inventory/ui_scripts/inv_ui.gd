extends Control

#load player inv
@onready var inv: Inv = preload("res://inventory/player_inventory.tres")
@onready var grid = $NinePatchRect/GridContainer
var is_open = false
var slot = preload("res://inventory/scenes/inv_ui_slot.tscn")
var totalslots: int = 9

func _ready():
	for i in range(totalslots):
		var new_slot = slot.instantiate()
		new_slot.inv_index = i
		grid.add_child(new_slot)
		new_slot.drag_data_update.connect(drag_data_update)
	inv.update.connect(update_slots)
	update_slots()
	close()

#update each slot with it corresponding inv slot
func update_slots():
	for i in range(min(inv.slots.size(), grid.get_child_count())):
		grid.get_child(i).update(inv.slots[i])


		#if "i" is press open inv
func _process(delta): 
	if Input.is_action_just_pressed("Inv"):
		if is_open:
			close()
		else:
			open()
		
func open():
	visible = true
	is_open = true
		
func close(): 
	visible = false
	is_open = false

func drag_data_update(new: InvSlot, original: InvSlot):
	print("update")
	var new_index = inv.slots.find(new)
	var old_index = inv.slots.find(original)

	if (new.item != original.item):
		inv.slots[new_index] = original
		inv.slots[old_index] = new
		update_slots()
	else:
		original.amount += new.amount
		new.item = null
		new.amount = 0
		inv.slots[new_index] = original
		inv.slots[old_index] = new
		update_slots()
