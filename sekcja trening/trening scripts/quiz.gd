extends CanvasLayer
#wczytwanie z pytania.json
var quiz_data = {}
var button_positions
var answer_button_scene := preload("res://sekcja trening/answer_button.tscn")
var button_size_x #if changes in answer_button.tscn it has to be manutally changed here
var button_list := []
const SCENE_PATH := "res://sekcja VN/mentorka.tscn"
const SCENE_PATH_CHALLANGE := "res://wyzwanie.tscn"
var timer := Timer.new()
var BASE_WINDOW_SIZE := Vector2(1280, 720)

var base_button_size: Vector2 

#inicjowanie answer_button z losowymi odpowiedziami
func _ready():
	BASE_WINDOW_SIZE = get_viewport().get_visible_rect().size
	button_size_x = 340.0 / BASE_WINDOW_SIZE.y
	update_button_positions()
	#signal for when window resizes
	get_window().size_changed.connect(_on_window_resized)

	load_quiz_file("res://sekcja trening/pytania.json")
	var question_dict = get_a_question()
	find_child("question_text").text = question_dict.keys()[0]
	if train_globals.challange_mode:
		find_child("question_text").text = "Pytanie ratunkowe!\n" +find_child("question_text").text
	var answers = question_dict.values()
	var answers_dic = answers[0] #this makes it a dictionary
	var count = 0
	for answer in answers_dic.keys(): #each loop makes ne button
		intantiete_button(button_positions[count], answer, int(answers_dic[answer]))
		count+=1
	count = 0


func update_button_positions():
	var win_size = get_viewport().get_visible_rect().size
	button_positions = [
		Vector2(10, 2*win_size.y/3),
		Vector2(10, win_size.y/2),
		Vector2(win_size.x/2 +10, 2*win_size.y/3),
		Vector2(win_size.x/2 +10, win_size.y/2)
	]


func _on_window_resized():
	update_button_positions()
	var win_size = get_viewport().get_visible_rect().size
	var scale_factor = 0.0
	scale_factor = win_size / BASE_WINDOW_SIZE
	for i in button_list.size():
		var button = button_list[i]
		if i < button_positions.size():
			button.position = button_positions[i]
		if base_button_size != Vector2.ZERO:
			if button is Control:
				button.size = base_button_size * scale_factor
			else:
				button.scale = scale_factor


func load_questions(): #loads questions into question bag
	if(train_globals.question_bag.is_empty()):
		for level in train_globals.question_pool: #"intro"
			for question in quiz_data[level]:
				train_globals.question_bag.push_back({question : quiz_data[level][question]})
func get_a_question()->Dictionary: #gets a random question for use in displaying a question
	if(train_globals.question_bag.is_empty()):
		load_questions()
		train_globals.question_bag.shuffle()
	return(train_globals.question_bag.pop_back())
func load_quiz_file(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var text = file.get_as_text()
		var parsed = JSON.parse_string(text)
		if parsed is Dictionary:
			quiz_data = parsed
		else:
			push_error("Dialogue JSON is not valid.")
	else:
		push_error("Could not load dialogue file at: " + path)

func intantiete_button(position: Vector2, answer_text: String, answer_is_correct: bool):
	var button = answer_button_scene.instantiate()
	add_child(button)
	button_list.push_back(button)
	button.position = position
	button.answered.connect(_tapped_answer_handler)
	button.text = answer_text
	button.set_meta("is_correct",answer_is_correct )

	if base_button_size == Vector2.ZERO:
		if button is Control:
			base_button_size = button.size
		else:
			base_button_size = Vector2.ONE # fallback, avoids div-by-zero scale math

func _tapped_answer_handler(is_correct: bool):
	if(is_correct):
		train_globals.precyzja+=5
		train_globals.szybkosc+=5
	else:
		train_globals.precyzja+=1
		train_globals.szybkosc+=1
	for but in button_list:
		but.disabled = true
	await get_tree().create_timer(2.0).timeout
	train_globals.energy -= 1
	#print("xpxle")
	if(train_globals.energy <=0 or train_globals.challange_mode): #training ended
		train_globals.energy = train_globals.max_energy
		if (train_globals.repeats % 3 == 0 and train_globals.repeats>0) or train_globals.challange_mode:
			get_tree().change_scene_to_file(SCENE_PATH_CHALLANGE)
		if(!train_globals.text_list.is_empty()): #moves to next segment of the story
			var scene: PackedScene = load(SCENE_PATH)
			var instance: Node = scene.instantiate()
			add_sibling(instance)
			queue_free()
			print("the end")
	else:
		get_tree().change_scene_to_file("res://sekcja trening/train_menu.tscn")
	print(is_correct)
