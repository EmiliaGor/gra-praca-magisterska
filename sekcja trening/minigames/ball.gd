extends RigidBody2D
var timer

# Called when the node enters the scene tree for the first time.
func _ready():
	timer = get_node("Timer")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	#print(body.name)
	if(body.name.begins_with("brick")): #there probably is better way to do this but this works
		body.hp -= 1
		if body.hp <= 0:
			body.destructor()
			print("aaaa")
	
	


func _on_timer_timeout():
	print("gravity increased")
	gravity_scale+=0.1
