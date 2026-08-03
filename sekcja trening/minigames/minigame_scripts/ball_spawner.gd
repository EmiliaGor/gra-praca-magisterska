extends Node2D
var ball = preload("res://sekcja trening/minigames/ball.tscn")
var ball_ammo_count: int
var balls_on_screen: int
# Called when the node enters the scene tree for the first time.
func _ready():
	ball_ammo_count = 20
	balls_on_screen = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func _unhandled_input(event):
	if event is InputEventScreenTouch:
		#gdy klik and nie ma piłek na ekranie and nie celujemy poniżej
		if !event.pressed and balls_on_screen==0 and (event.position - global_position).normalized().y<-0.1:
			for i in ball_ammo_count:
				var ball_inst = ball.instantiate()
				add_child(ball_inst)
				balls_on_screen+=1
				ball_inst.apply_central_impulse(1500*((event.position - ball_inst.global_position).normalized()))
				#print((ball_inst.position - event.position).normalized())
				#print(i)
				await get_tree().create_timer(0.08).timeout
				#print(ball_inst.position)




func _on_area_2d_body_entered(body):
	#print("aaa")
	body.queue_free()
	balls_on_screen-=1
	#pass # Replace with function body.
