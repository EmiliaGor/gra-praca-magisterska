extends CharacterBody2D
var tile_map 
var TILE_SIZE = 100
var swipe_length = 50
var start_pos: Vector2
var current_pos: Vector2
var is_swiping = false
var swipe_treshold =50
var direction: String
var move_speed = 5000
var tween: Tween
@export var move_ease: Tween.EaseType = Tween.EASE_OUT
@export var move_duration: float = 0.35
var win_scene := preload("res://sekcja trening/minigames/win_minigame.tscn")
var timer_label
var timer
# Called when the node enters the scene tree for the first time.
func _ready():
	tile_map = get_parent()
	direction = "stop"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#if(position.x - x_cross_number>=25):
	
	var flag = false
	var current_tile: Vector2i = tile_map.local_to_map(global_position)
	var target_tile: Vector2i
	target_tile.x = round(Vector2.UP.rotated(rotation).x) + current_tile.x
	target_tile.y = round(Vector2.UP.rotated(rotation).y) + current_tile.y
	#_check_swipe()
	if direction != "stop":
		#print(position)
		if direction == "right":
			#var cell = tile_map.local_to_map(self.position)
			#var neighbor = tile_map.get_neighbor_cell(cell, TileSet.CELL_NEIGHBOR_RIGHT_SIDE)
			move_to(find_pos_to_move_to(Vector2i.RIGHT))
			#
		elif direction == "left":
			move_to(find_pos_to_move_to(Vector2i.LEFT))
			#var cell = tile_map.local_to_map(self.position)
			#var neighbor = tile_map.get_neighbor_cell(cell, TileSet.CELL_NEIGHBOR_LEFT_SIDE)
			#if tile_map.is_walkable(neighbor):
				#velocity = Vector2(-move_speed*delta, 0)
			#else:
				#
				#flag = true
				##stop()
		elif direction == "up":
			move_to(find_pos_to_move_to(Vector2i.UP))
			#var cell = tile_map.local_to_map(self.position)
			#var neighbor = tile_map.get_neighbor_cell(cell, TileSet.CELL_NEIGHBOR_TOP_SIDE)
			#if tile_map.is_walkable(neighbor):
				#velocity = Vector2(0, -move_speed *delta)
			#else:
				#
				#flag = true#stop()
#
		elif direction == "down":
			move_to(find_pos_to_move_to(Vector2i.DOWN))
			#var cell = tile_map.local_to_map(self.position)
			#var neighbor = tile_map.get_neighbor_cell(cell, TileSet.CELL_NEIGHBOR_BOTTOM_SIDE)
			#if tile_map.is_walkable(neighbor):
				#velocity = Vector2(0, move_speed *delta)
				##print("aaa")
				##tile_map.local_to_map(position)
			#else: 
				##:
				#flag = true
				##stop()
				
				
#
	#if(abs(position.x - x_cross_number)>=50) :
		#print(position.x)
		#print(x_cross_number)
		#x_cross_number = position.x
		#if(flag):
#
			#stop()
		#
			#flag = false
	#move_and_slide()
	#print(current_tile)
	
func stop():
	#if((position.x as int % 50 == 25) and (position.y as int % 50 == 25)):
	print(position)
	direction = "stop"
	velocity = Vector2(0,0)
	
#func find_pos_to_move_to(dir):#this finds furthest not wall tile in a direction+
	#var cur_tile = tile_map.local_to_map(position)
	#var neighbour_tile = tile_map.get_neighbor_cell(cur_tile,dir)
	#var vect = 0
	#while(not tile_map.is_wall(neighbour_tile)):
		#vect += 50
		#cur_tile = neighbour_tile
		#neighbour_tile = tile_map.get_neighbor_cell(cur_tile, dir)
	##print(tile_map.map_to_local(cur_tile))
	#direction = "stop"
	#return (position + Vector2(vect - 25, 0 -25))
	
	
func find_pos_to_move_to(dir: Vector2i) -> Vector2:
	
	var cur_tile = tile_map.local_to_map(position)
	var neighbour_tile = cur_tile + dir
	var steps = 0
	#print(Vector2(dir))
	print(position + Vector2(dir) * (steps * TILE_SIZE) - Vector2(TILE_SIZE/2, TILE_SIZE/2))

	while not tile_map.is_wall(neighbour_tile):
		steps += 1
		cur_tile = neighbour_tile
		neighbour_tile = cur_tile + dir

	direction = "stop"
	return  Vector2(dir) * (steps * TILE_SIZE)

func move_to(target_position: Vector2) -> void:
	print(target_position)
	if tween:
		tween.kill()
	tween = create_tween()
	tween.set_ease(move_ease)
	tween.tween_property(self, "position", target_position, move_duration).as_relative()

	
#func swipe_detection():
	#if(Input.is_action_just_pressed("mouse button")):
		#if (not is_swiping):
			#is_swiping = true
			#start_pos = get_global_mouse_position()
	#if(Input.is_action_pressed("mouse button")):
		#if is_swiping:
			#current_pos= get_global_mouse_position()
			#if(start_pos.distance_to(current_pos)>=swipe_length):
				#if(abs(start_pos.y-current_pos.y)<=swipe_treshold):
					#if start_pos.x-current_pos.x<0:
						#print("right swipe")
						#direction = "right"
					#elif start_pos.x-current_pos.x>0  :
						#print("left swipe")
						#direction = "left"
					#is_swiping = false
				#elif(abs(start_pos.x-current_pos.x)<=swipe_treshold):
					#if start_pos.y-current_pos.y>0:
						#print("up swipe")
						#direction = "up"
					#elif start_pos.y-current_pos.y<0  :
						#print("down swipe")
						#direction = "down"
					#is_swiping = false
	#else:
		#is_swiping = false

func _input(event): #where the movement magic happens
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_start_swipe(event.position)
		else:
			is_swiping = false
	elif event is InputEventScreenTouch:
		if event.pressed:
			_start_swipe(event.position)
		else:
			is_swiping = false
	elif event is InputEventMouseMotion and is_swiping:
		current_pos = event.position
		_check_swipe()
	elif event is InputEventScreenDrag and is_swiping:
		current_pos = event.position
		_check_swipe()


func _start_swipe(pos):
	is_swiping = true
	start_pos = pos


func _check_swipe(): #so we don't have to repeat code
	if start_pos.distance_to(current_pos) >= swipe_length:
		if abs(start_pos.y - current_pos.y) <= swipe_treshold:
			if start_pos.x - current_pos.x < 0:
				print("right swipe")
				direction = "right"
			elif start_pos.x - current_pos.x > 0:
				print("left swipe")
				direction = "left"
			is_swiping = false
		elif abs(start_pos.x - current_pos.x) <= swipe_treshold:
			if start_pos.y - current_pos.y > 0:
				print("up swipe")
				direction = "up"
			elif start_pos.y - current_pos.y < 0:
				print("down swipe")
				direction = "down"
			is_swiping = false

func _on_area_2d_body_entered(body):
	train_globals.szybkosc += 10
	var tree = get_tree()
	get_parent().get_parent().add_child(win_scene.instantiate())
	await get_tree().create_timer(2.0).timeout
	tree.call_deferred("change_scene_to_file", "res://sekcja trening/quiz.tscn")
	call_deferred("queue_free")
