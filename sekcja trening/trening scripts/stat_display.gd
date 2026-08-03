extends Node2D

@export var kind: int
var text_child
# Called when the node enters the scene tree for the first time.
func _ready():
	pass
			
func _enter_tree():
	for child in get_children():
		if child is RichTextLabel:
			text_child = child 
	if(kind==1):
		text_child.text = str(train_globals.precyzja)
	elif(kind==2):
		text_child.text = str(train_globals.szybkosc)
	elif(kind==3):
		text_child.text = str(train_globals.sila)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
