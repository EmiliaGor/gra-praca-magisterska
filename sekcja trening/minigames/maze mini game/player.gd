extends Node2D
var tile_map 
var swipe_length = 50
var start_pos: Vector2
var current_pos: Vector2
var is_swiping = false
var swipe_treshold =10
var direction: String
# Called when the node enters the scene tree for the first time.
func _ready():
	tile_map = get_parent()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var current_tile: Vector2i = tile_map.local_to_map(global_position)
	var target_tile: Vector2i
	target_tile.x = round(Vector2.UP.rotated(rotation).x) + current_tile.x
	target_tile.y = round(Vector2.UP.rotated(rotation).y) + current_tile.y
	swipe_detection()
	#print(current_tile)
	
	
func swipe_detection():
	if(Input.is_action_just_pressed("mouse button")):
		if (not is_swiping):
			is_swiping = true
			start_pos = get_global_mouse_position()
	if(Input.is_action_pressed("mouse button")):
		if is_swiping:
			current_pos= get_global_mouse_position()
			if(start_pos.distance_to(current_pos)>=swipe_length):
				if(abs(start_pos.y-current_pos.y)<=swipe_treshold):
					if start_pos.y-current_pos.y<0:
						print("right swipe")
						direction = "right"
					elif start_pos.y-current_pos.y>0  :
						print("left swipe")
						direction = "left"
					is_swiping = false
				elif(abs(start_pos.x-current_pos.x)<=swipe_treshold):
					if start_pos.x-current_pos.x<0:
						print("up swipe")
						direction = "up"
					elif start_pos.x-current_pos.x>0  :
						print("down swipe")
						direction = "down"
					is_swiping = false
	else:
		is_swiping = false
			
func move_player():
	if direction == "right":
		pass
	elif direction == "left":
		pass
	elif direction == "up":
		pass
	elif direction == "down":
		pass
