extends Button

signal answered(correct)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_down():
	if get_meta("is_correct"):
		modulate = Color(0, 1, 0, 1)
	else: 
		modulate = Color(1,0, 0, 1)
	answered.emit(get_meta("is_correct"))
