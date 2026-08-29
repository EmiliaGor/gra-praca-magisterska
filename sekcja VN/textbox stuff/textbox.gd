extends CanvasLayer
const yn_scene = preload("res://sekcja VN/textbox stuff/yn.tscn")
@onready var textbox_container = $MarginContainer
@onready var start_symbol = $MarginContainer/MarginContainer/HBoxContainer/Start
@onready var end_symbol = $MarginContainer/MarginContainer/HBoxContainer/End
@onready var label = $MarginContainer/MarginContainer/HBoxContainer/Label
var postion_screen_hight_ratio = 0.8
enum State {
	READY,
	SHOWING,
	FINISHED
}

var current_state = State.READY
var text_queue = []
var current_line = ""

var timer := Timer.new()

func _ready():
	add_child(timer)
	timer.wait_time = 1.0
	timer.one_shot = true
	timer.timeout.connect(func(): find_child("Button").visible = true)
	if(!train_globals.text_list.is_empty()):
		var list = train_globals.text_list.pop_front()
		set_meta("segment", list[0])
		set_meta("part", list[1])
	else:
		print("nie ma tekstu do wczytania")
	text_queue = dialogue_manager.get_dialogue(get_meta("segment"), (get_meta("part")))
	var child = find_child("sprite")
	#child.global_position.y = get_viewport().get_visible_rect().size.y*0.8 - (child.texture.get_height()/2)
	#child.global_position.x = get_viewport().get_visible_rect().size.x / 2
	display_text()

func queue_text(next_text):
	# Adds a new line of text to the dialogue queue.
	text_queue.append(next_text)

func show_textbox():
	# Displays the textbox UI and sets the symbol markers.
	textbox_container.show()
	start_symbol.text = "*"
	end_symbol.text = "v"
	find_child("Button").visible=true 
func hide_textbox():
	# Hides the textbox UI and clears any existing text or queued lines.
	label.text = ""
	start_symbol.text = ""
	end_symbol.text = ""
	textbox_container.hide()
	text_queue.clear()
	current_line = ""
	find_child("Button").visible=false 

func display_text():
	# Sets the label text to the current dialogue line and updates the UI symbols.
	if text_queue.is_empty():
		change_state(State.FINISHED)
		print("finished text")
		return
	current_line = text_queue.pop_front() 
	#tu sprawdzam teks pod względem komend
	if(current_line.begins_with("&yn")):
		hide_textbox()
		#tworzymy pytanie
		var yn_instance = yn_scene.instantiate()
		yn_instance.choice_made.connect(_on_yn_choice_made) #by sygnał działał
		add_child(yn_instance)
	elif(current_line.begins_with("&obraz")):
		var obr_path = text_queue.pop_front()
		var obr = load(obr_path)
		if(obr == null):
			push_error("error: błędna ścieżka do obrazu")
		var obr_instance = obr.instantiate()
		add_child(obr_instance)
		obr_instance.global_position = Vector2(0,-1040) # potrzeby offset by ustawić gdzie chcemy
		#print(obr_instance.global_position)
	elif(current_line.begins_with("&swap")):
		var sprite_path = text_queue.pop_front()
		sprite_swap(sprite_path)
	elif(current_line.begins_with("&scene")):
		var scene_path = text_queue.pop_front()
		get_tree().change_scene_to_file(scene_path)
	elif(current_line.begins_with("&end")):
		if(get_meta("part") in ["idiomy","mimika","kontakt wzrokowy"]):
			train_globals.question_pool.push_back(get_meta("part"))
		get_tree().change_scene_to_file("res://sekcja trening/train_menu.tscn")
		queue_free()
	else:
		label.text = current_line
		show_textbox()
		change_state(State.SHOWING)

func show_next_line():
	# Displays the next line in the queue, or finishes dialogue if the queue is empty.
	display_text()
	timer.start()
	find_child("Button").visible = false

func update_path():
	text_queue = dialogue_manager.get_dialogue(get_meta("segment"), (get_meta("part")))
	show_next_line()
	

func change_state(next_state):
	# Updates the current state of the dialogue box.
	current_state = next_state

func sprite_swap(path):
	var child = find_child("sprite")
	var new_texture = load(path)
	if(new_texture == null):
		push_error("error: błędna ścieżka do sprita")
	child.texture = new_texture 
	child.global_position.y = get_viewport().get_visible_rect().size.y * 0.8 - (child.texture.get_height()/2)
	child.global_position.x = get_viewport().get_visible_rect().size.x / 2
	get_viewport().get_visible_rect().size
	print("swaped sprite")
	#
#func hide_textbox():
	#find_child("Button").visible=false 
	#find_child("MarginContainer").visible=false 
	
func _on_button_pressed():
	if current_state == State.SHOWING:
		show_next_line()
	if current_state == State.FINISHED:
		hide_textbox()
		change_state(State.READY)
	#show_textbox()

#wybór tak nie w jsonie działa na tym że ścieżki po tej odpowiedzi mają dodane y/n
func _on_yn_choice_made(choice):
	if choice:
		set_meta("part",get_meta("part") + "y" )
		update_path()
	else:
		set_meta("part",get_meta("part") + "n" )
		update_path()
	show_textbox()
	
