extends Area2D

var players_by_the_fire:int = 0
var stars_1 = preload("res://sprites/sprites/endmenu_1star.png")
var stars_2 = preload("res://sprites/sprites/endmenu_2star.png")
var stars_3 = preload("res://sprites/sprites/endmenu_3star.png")

# one point is awarded just for winning at all, and the second is 
# awarded by default, and subtracted on timeout
var bonuspoints:int = 1

# The goal here is to check if the two players are there in the campfire's
# range. if they are, then the next level commences.
# if there's one player left, only one player is needed.
# but the points gained are lower. it's a worse level pass.

func _on_body_entered(body):
	for node in get_tree().get_nodes_in_group("players"):
		if body == node:
			players_by_the_fire += 1
	
	if $"../Camera2D/EssentialUI/DeathTimerLabel".dead_player_count == 0:
		if players_by_the_fire > 1:
			bonuspoints += 1
			
			if bonuspoints > 1:
				$"../Camera2D/EssentialUI/CompletionScreen/TextureRect".texture = stars_3
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true
			elif bonuspoints == 1:
				$"../Camera2D/EssentialUI/CompletionScreen/TextureRect".texture = stars_2
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true
			else:
				$"../Camera2D/EssentialUI/CompletionScreen/TextureRect".texture = stars_1
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true
	else:
		if players_by_the_fire > 0:
			if bonuspoints > 1:
				$"../Camera2D/EssentialUI/CompletionScreen/TextureRect".texture = stars_3
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true
			elif bonuspoints == 1:
				$"../Camera2D/EssentialUI/CompletionScreen/TextureRect".texture = stars_2
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true
			else:
				$"../Camera2D/EssentixalUI/CompletionScreen/TextureRect".texture = stars_1
				$"../Camera2D/EssentialUI/CompletionScreen".visible = true

func _on_body_exited(body):
	for node in get_tree().get_nodes_in_group("players"):
		if body == node:
			players_by_the_fire -= 1

func _on_bonus_timer_timeout():
	bonuspoints -= 1
