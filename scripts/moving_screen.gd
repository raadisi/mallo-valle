extends Camera2D

@export var end_xcoord:int 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.position.x < end_xcoord:
		self.position.x += 1.35 * (delta *  100)
