extends Node2D
var ball = preload("res://sekcja trening/minigames/ball.tscn")
var loose_scene := preload("res://sekcja trening/minigames/loose_minigame.tscn")

var ball_ammo_count: int
var balls_on_screen: int
@export var number_of_shots: int =3

var label
# Called when the node enters the scene tree for the first time.
func _ready():
	label = get_child(-1)
	ball_ammo_count = 10
	balls_on_screen = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	label.text = "Pozostałe strzały: " + str(number_of_shots)
	if number_of_shots < 0:
		print("przegrana")
		var tree = get_tree()
		get_parent().add_child(loose_scene.instantiate())
		await get_tree().create_timer(2.0).timeout
		train_globals.precyzja +=2 #punkty za przegraną

		tree.call_deferred("change_scene_to_file", "res://sekcja trening/quiz.tscn")
		call_deferred("queue_free")
	
func _unhandled_input(event):
	if event is InputEventScreenTouch:
		#gdy klik and nie ma piłek na ekranie and nie celujemy poniżej
		if !event.pressed and balls_on_screen==0 and (event.position - global_position).normalized().y<-0.1:
			number_of_shots -= 1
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
