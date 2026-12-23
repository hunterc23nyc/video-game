extends Node2D

var rng = RandomNumberGenerator.new()

@export var noise: FastNoiseLite
@export var width: int = 2000
@export var height: int = 2000
@export var island_falloff: float = 1.1
@export var noise_scale: float = 0.1
@export var water_height: float = -0.1
@export var sand_height: float = -0.05
@export var dirt_height: float = 0.0

@onready var player = $"../player"
var chunk_size = 2000
var view_distance = chunk_size/2
var tile_size = 32

@export var terrain: TileMapLayer

func _ready() -> void:
	generate_seed()
	await get_tree().process_frame
	view_distance = chunk_size/2-1
	print(player.position.x, player.position.y)
	create_terrain(player.position.x/view_distance-view_distance, player.position.y/view_distance-view_distance)

func _physics_process(delta: float) -> void:
	var world_size = terrain.get_used_rect() as Rect2i
	var world_size_start = world_size.position
	var world_size_end = world_size.end
	var local_player_pos = Vector2i(terrain.to_local(player.global_position))
	var player_position_positive = (player.position / tile_size) + Vector2(view_distance,view_distance)
	var player_position_negative = (player.position / tile_size) - Vector2(view_distance,view_distance)

	if world_size.get_center().distance_to(local_player_pos / 32) > 10:
	# Your code here
		print(world_size.get_center())
		print(local_player_pos.x)
		print(player.position.x)
		#create_terrain(local_player_pos.x/32-view_distance, local_player_pos.y/32-view_distance)



func generate_seed(): 
	noise.seed = rng.randi()
	
	
func create_terrain(x,y):
	terrain.clear()
	var center = Vector2(0,0)
	var max_dist = min(width, height) / 2.0
	
	for _x in range(chunk_size):
		for _y in range(chunk_size):
			
			var n2d = noise.get_noise_2d(_x + x, _y + y)
			var dist = Vector2(_x + x, _y + y).distance_to(center) / max_dist
			var atlas_position = Vector2i()

			dist = clamp(dist, 0.0, 1.0)
			n2d = (n2d + .5) - (pow(dist, 1.5) * island_falloff)

			
			
			if n2d < water_height:
				atlas_position = Vector2i(1,0)
			elif n2d < sand_height and n2d >= water_height:
				atlas_position = Vector2i(1,1)
			elif n2d < dirt_height and n2d >= sand_height:
				atlas_position = Vector2i(0,1)
			else:
				atlas_position = Vector2i(0,0)
			if terrain.get_cell_source_id(Vector2i(_x+x,_y+y)) == -1:
				terrain.set_cell(Vector2i(_x+x,_y+y),0, atlas_position)
			
