extends TileMapLayer
var x_dim =7
var y_dim = 13

var allow_loops = false
const main_layer = 0
const normal_wall_atlas_coords = Vector2i(1, 0)
const walkable_atlas_coords = Vector2i(0, 0)
const SOURCE_ID = 1
var timer_label
var timer
var loose_scene := preload("res://sekcja trening/minigames/loose_minigame.tscn")
@export var time = 20.0

var adj4 = [
	Vector2i(-1, 0),
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(0, -1),
]
# Called when the node enters the scene tree for the first time.
func _ready():
	#place_border()
	timer_label = find_child("Label")
	timer = find_child("Timer")
	timer.one_shot = true
	timer.set_wait_time(time)
	timer.start()
	dfs(Vector2i(0,0))
	print("aaa")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	timer_label.text = str(timer.get_time_left() as int)
	
func delete_cell_at(pos: Vector2):
	set_cell(pos)
		
func place_wall(pos: Vector2):
	set_cell(pos, SOURCE_ID, normal_wall_atlas_coords)
	#print(pos)


func will_be_converted_to_wall(spot: Vector2i):
	return (spot.x % 2 == 1 and spot.y % 2 == 1)
	
	
func is_wall(pos):
	return get_cell_atlas_coords(pos) in [
		normal_wall_atlas_coords
	]
	
func is_walkable(pos):
	return get_cell_atlas_coords(pos) in [
		walkable_atlas_coords
	]


func can_move_to(current: Vector2i):
	return (
			current.x >= 0 and current.y >= 0 and\
			current.x <= x_dim and current.y <= y_dim and\
			not is_wall(current)
	)


func dfs(start: Vector2i):
	var fringe: Array[Vector2i] = [start]
	var seen = {}
	while fringe.size() > 0:
		var current: Vector2i 
		current = fringe.pop_back() 
		if !(current in seen):
			seen[current] = true
			set_cell(current, SOURCE_ID, walkable_atlas_coords)
			var found_new_path = false
			adj4.shuffle()
			for pos in adj4:
				var new_pos = current + pos
				if new_pos not in seen and can_move_to(new_pos):
					#var chance_of_no_loop = randi_range(1, 1)
					#if allow_loops:
						#chance_of_no_loop = randi_range(1, 5)
					if will_be_converted_to_wall(new_pos): #and chance_of_no_loop == 1:
						place_wall(new_pos)
						print("aaaa")
					else:
						found_new_path = true
						fringe.append(new_pos)
			
		#if we hit a dead end or are at a cross section
			if not found_new_path:
				place_wall(current)
		#else: print("aaaa")


func _on_timer_timeout():
	train_globals.precyzja +=2 #punkty za wygraną
	var tree = get_tree()
	get_parent().add_child(loose_scene.instantiate())
	await get_tree().create_timer(2.0).timeout
	tree.call_deferred("change_scene_to_file", "res://sekcja trening/quiz.tscn")
