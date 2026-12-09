extends Panel


@onready var item_visual: TextureRect = $CenterContainer/Panel/item_display
@onready var amount_text: Label = $CenterContainer/Panel/Label
@onready var selection_box = $SelectionRect
@export var slot_data: InvSlot

var selected = false
var can_select = false

signal drag_data_update(new: InvSlot, original: InvSlot)

func _ready() -> void:
	add_to_group("slots")
	gui_input.connect(on_mouse_clicked)

#update tiem show item if there is item else no show
func update (slot: InvSlot):
	if !slot.item:
		item_visual.visible = false
		amount_text.visible = false
		deselect()
	else:
		item_visual.visible = true
		if slot.amount > 1:
			"text visible"
			amount_text.visible = true
		amount_text.text = str(slot.amount)
		item_visual.texture = slot.item.texture

	slot_data = slot
		
	
func on_mouse_clicked(event: InputEvent):
	if (event.is_action_pressed("select")):
		select()
		get_tree().call_group("gear_puzzle", "select_item", slot_data)
		
func select():
	if (can_select):
		if (selected): 
			deselect()
		else:
			get_tree().call_group("slots", "deselect")
			selected = true
			selection_box.visible = true

func deselect():
	selected = false
	selection_box.visible = false
		
func enable_selection():
	can_select = true
	
func disable_selection():
	get_tree().call_group("slots", "deselect")
	can_select = false
	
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
	
