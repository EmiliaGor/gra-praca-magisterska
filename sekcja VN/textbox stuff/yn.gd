extends CanvasLayer


signal choice_made(choice)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func tak_button_down():
	choice_made.emit(true)
	queue_free()

func nie_button_down():
	choice_made.emit(false)
	queue_free()
		
