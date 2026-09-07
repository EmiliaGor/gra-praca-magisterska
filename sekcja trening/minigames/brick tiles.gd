extends TileMapLayer
var brick = preload("res://sekcja trening/minigames/brick.tscn")
var direction = "up"
var directions = ["up", "right", "down", "left"]
var initial_cell_number: int
# Called when the node enters the scene tree for the first time.
func _ready():
	initial_cell_number = get_used_cells().size()
	
	await tunel()
	await cull()
	var usedCells = get_used_cells()
	update_internals()
	for cell in usedCells:
		var brick_inst = brick.instantiate()
		brick_inst.position = map_to_local(cell)
		add_child(brick_inst)
	clear()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func tunel():
	var bot_row = get_cells_in_row(4)
	bot_row.shuffle()
	var current = bot_row.pop_front()
	var keep_dir_chance = 5
	var min_iterations = 10
	var max_iterations = 20
	var iterations = 0
	if current == null:
		return  # no cells in row 4, nothing to tunnel from
	while (iterations < min_iterations or randi_range(0, initial_cell_number) < 2 * get_used_cells().size()) and iterations < max_iterations:
		iterations += 1
		var neighbours = get_surrounding_cells(current)
		var used = get_used_cells()
		neighbours = neighbours.filter(func(cell): return cell in used)
		if direction == "up" and current + Vector2i(0, -1) in neighbours:
			for j in keep_dir_chance:
				neighbours.push_back(current + Vector2i(0, -1))
		if direction == "down" and current + Vector2i(0, 1) in neighbours:
			for j in keep_dir_chance:
				neighbours.push_back(current + Vector2i(0, 1))
		if direction == "left" and current + Vector2i(-1, 0) in neighbours:
			for j in keep_dir_chance:
				neighbours.push_back(current + Vector2i(-1, 0))
		if direction == "right" and current + Vector2i(1, 0) in neighbours:
			for j in keep_dir_chance:
				neighbours.push_back(current + Vector2i(1, 0))
		neighbours.shuffle()
		var for_deletion = current
		current = neighbours.pop_front()
		if current == null:
			erase_cell(for_deletion)
			break
		erase_cell(for_deletion)
		var direction_bag = directions.duplicate()
		for j in 2:
			direction_bag.push_back(direction)
		direction_bag.shuffle()
		direction = direction_bag.pop_front()
		
func cull():
	for cell in get_used_cells():
		if randi() % 3 == 0:
			erase_cell(cell)	
			
func get_cells_in_row(row: int) -> Array[Vector2i]:
	var cells_in_row: Array[Vector2i] = []
	for cell in get_used_cells():
		if cell.y == row:
			cells_in_row.append(cell)
	return cells_in_row
