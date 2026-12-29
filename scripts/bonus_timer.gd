extends Label

var timeleft:float = 45.0

var bonustimeout = false

func _process(_delta):
	if bonustimeout == false:
		timeleft = $Timer.time_left
		self.text = "Finish in under 45 seconds for a bonus. 
	Time left: " + str(int(timeleft))

func _on_timer_timeout():
	bonustimeout = true
	self.text = "Time's Up! No bonus star for you >:("
