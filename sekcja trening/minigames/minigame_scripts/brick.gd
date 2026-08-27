extends RigidBody2D
var hp: int
var label
# Called when the node enters the scene tree for the first time.
var win_scene := preload("res://sekcja trening/minigames/win_minigame.tscn")
func _ready():
	globals.brick_count += 1
	print(globals.brick_count)
	hp=10
	label = get_node("hp_text")
	label.text = str(hp)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	label.text = str(hp)
	#if(hp<=0):
		#get_tree().change_scene_to_file("res://sekcja trening/quiz.tscn")
	

func destructor():
	globals.brick_count -= 1
	print(globals.brick_count)
	if(globals.brick_count<=0):
		get_parent().add_child(win_scene.instantiate())
		await get_tree().create_timer(2.0).timeout
		train_globals.precyzja +=10 #punkty za wygraną
		var tree = get_tree()
		tree.call_deferred("change_scene_to_file", "res://sekcja trening/quiz.tscn")
	call_deferred("queue_free")
