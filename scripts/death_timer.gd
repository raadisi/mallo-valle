extends RichTextLabel

var got_player_alive = true
var timeleft
var dead_player_count = 0

func _process(delta):
	for node in get_tree().get_nodes_in_group("players"):
		if is_instance_valid(node):
			if node.this_player_conscious == false: # presuming that a dead player would be queue_free'd and not valid
				timeleft = node.death_timer 
				self.text = "A Player has died! They have " + str(timeleft) + " seconds left"
	
	if (dead_player_count == 1):
		$".".text = "One player is out."
	elif (dead_player_count == 2):
		$".".text = "Both players are out. Good night."
		reset()
		dead_player_count += 1 # to break the loop after calling reset once
	elif dead_player_count > 2:
		$".".text = "Both players are out. Good night."

func on_player_death(): # only happens on permadeath
	dead_player_count += 1
	print("dead players: " , dead_player_count)

func reset():
	$WorldResetTimer.start()

func _on_world_reset_timer_timeout():
	get_tree().reload_current_scene()
