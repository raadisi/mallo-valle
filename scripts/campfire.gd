extends Area2D

var players_by_the_fire:int = 0

# The goal here is to check if the two players are there in the campfire's
# range. if they are, then the next level commences.
# if there's one player left, only one player is needed.
# but the points gained are lower. it's a worse level pass.

func _on_body_entered(body):
	for node in get_tree().get_nodes_in_group("players"):
		if body == node:
			players_by_the_fire += 1
	
	if $"../EssentialUI/DeathTimerLabel".dead_player_count == 0:
		if players_by_the_fire > 1:
#			flawless victory
			print("you both win :D")
#			give a score end, maybe a menu to go to the next, freeze it all idk
	else: 
		if players_by_the_fire > 0:
#			flawed victory
			print("you win")
			#give a score end, maybe a menu to go to the next, freeze it all idk

func _on_body_exited(body):
	for node in get_tree().get_nodes_in_group("players"):
		if body == node:
			players_by_the_fire -= 1
