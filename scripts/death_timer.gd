extends RichTextLabel

var got_player_alive = true
var timeleft
var dead_player_count = 0

func _process(delta):
#	also a problem, it's checking for specifically player 1's timer..
	for node in get_tree().get_nodes_in_group("players"):
		if is_instance_valid(node):
			timeleft = $"../Player".death_timer 
			self.text = "A Player has died! They have " + str(timeleft) + " seconds left"

func on_player_death():
	dead_player_count += 1
	if dead_player_count == 1:
		self.text = "One player is out."
	else:
		self.text = "Both players are out. Good night."
