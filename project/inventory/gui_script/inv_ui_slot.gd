extends Panel


@onready var item_visual: TextureRect = $CenterContainer/Panel/item_display
@onready var amount_text: Label = $CenterContainer/Panel/Label
@export var slot_data: InvSlot
@onready var inv_index: int

signal drag_data_update(new: InvSlot, original: InvSlot)


#update tiem show item if there is item else no show
func update (slot: InvSlot):
	if !slot.item:
		item_visual.visible = false
		amount_text.visible = false
	else:
		item_visual.visible = true
		if slot.amount > 1:
			amount_text.visible = true
		#print(slot_data.item)
		amount_text.text = str(slot.amount)
		item_visual.texture = slot.item.texture

	slot_data = slot


#func _gui_input(event: InputEvent) -> void:
	#if event is InputEventMouseButton and event.pressed:
		#if event.button_index == MOUSE_BUTTON_RIGHT:
			#
			#_right_click()
			#print("right click")
#
#func _right_click():
	#if not slot_data.item:
		#return null
	#slot_data.amount-=1
	#update(slot_data)
	#var preview = $CenterContainer/Panel.duplicate()
	#set_drag_preview(preview)


func _get_drag_data(at_position: Vector2) -> Variant:
	if not slot_data.item:
		print("empty slot")
		return null
	var preview = $CenterContainer/Panel.duplicate()
	set_drag_preview(preview)
	return self
		
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
		return true
	
func _drop_data(at_position: Vector2, data: Variant) -> void:
	print("dropped")
	drag_data_update.emit(self.slot_data, data.slot_data)
		
	
