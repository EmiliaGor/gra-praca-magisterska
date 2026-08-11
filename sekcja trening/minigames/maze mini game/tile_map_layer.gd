extends TileMapLayer
var x_dim = 12
var y_dim = 24

var allow_loops = true
const main_layer = 0
const normal_wall_atlas_coords = Vector2i(0, 0)
const walkable_atlas_coords = Vector2i(1, 0)
const SOURCE_ID = 1

var adj4 = [
	Vector2i(-1, 0),
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(0, -1),
]
# Called when the node enters the scene tree for the first time.
func _ready():
	#place_border()
	dfs(Vector2i(0,0))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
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
		#Globals.letters_to_show.pop_front()
		if current in seen or not can_move_to(current):
			#if Globals.show_labels and Globals.step_delay > 0:
				#await get_tree().create_timer(Globals.step_delay).timeout
			continue
			#
		seen[current] = true
		#if current in spot_to_label:
			#for node in spot_to_label[current]:
				#node.queue_free()
##			var existing_letter = find_child(spot_to_letter[current])
#			if existing_letter != null:
#				existing_letter.queue_free()
		if current.x % 2 == 1 and current.y % 2 == 1:
			#print(current)
			place_wall(current)
			continue
			
		set_cell(current, SOURCE_ID, walkable_atlas_coords)
		#if Globals.step_delay > 0:
			#await get_tree().create_timer(Globals.step_delay).timeout
		
		
		var found_new_path = false
		adj4.shuffle()
		for pos in adj4:
			var new_pos = current + pos
			if new_pos not in seen and can_move_to(new_pos):
				var chance_of_no_loop = randi_range(1, 1)
				if allow_loops:
					chance_of_no_loop = randi_range(1, 5)
				if will_be_converted_to_wall(new_pos) and chance_of_no_loop == 1:
					place_wall(new_pos)
				else:
					found_new_path = true
					fringe.append(new_pos)
					#if Globals.show_labels:
						#if new_pos not in spot_to_letter:
							#spot_to_letter[new_pos] = char(current_letter_num)
							#current_letter_num += 1
						#Globals.letters_to_show.push_front(spot_to_letter[new_pos])	
						#place_label(new_pos, spot_to_letter[new_pos])
		#if we hit a dead end or are at a cross section
		if not found_new_path:
			place_wall(current)
	#for x in x_dim:
		#for y in y_dim:
			#var p = Vector2i(x, y)
			#if p not in seen:
				#print("Never visited:", p)

#func place_label(pos: Vector2i, text: String):
	#var current_label: Label = label.instantiate()
	#current_label.text = text
	#current_label.name = text
	#add_child.call_deferred(current_label)
	#if pos not in spot_to_label:
		#spot_to_label[pos] = []
	#spot_to_label[pos].append(current_label)
	#current_label.position = map_to_local(pos) - (Vector2i(64, 50)  / 2.0)
	#
