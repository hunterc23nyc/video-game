extends TileMapLayer

@export var background: TileMapLayer
var size = get_used_rect().size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_background_to_match():
	for x in size.x:
		for y in size.y:
			background.set_cell(Vector2i(x,y),1,Vector2i.ZERO,1)
