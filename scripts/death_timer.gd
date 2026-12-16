extends RichTextLabel

var got_player_alive = true
var timeleft
var dead_player_count = 0

func _process(delta):
	for node in get_tree().get_nodes_in_group("players"):
		if is_instance_valid(node):
			timeleft = node.death_timer 
			self.text = "A Player has died! They have " + str(timeleft) + " seconds left"

func on_player_death():
	dead_player_count += 1
	print("dead players: " , dead_player_count)
	if dead_player_count == 1:
		$".".text = "One player is out."
	else:
		$".".text = "Both players are out. Good night."
