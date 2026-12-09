extends CharacterBody2D

var speed:int
const MAX_SPEED:int = 500.0

var jump_velocity = -700.0
var is_jumping = false
var current_anim = "default"

var this_player_alive = true

# coyote time allows players to jump for a set time after leaving ground
@export var coyote_time:float
var coyote_timer:float = 0


# UPDATE THIS, OLD SCRIPT, USE THE PLAYER 1 COPYPASTE THEN CHANGE INPUTS



func _physics_process(delta):
	# gravity, snappier falling, coyote time check
	if not is_on_floor():
		velocity += get_gravity() * delta * 2
		coyote_timer -= delta
		$AnimatedSprite2D.play("jumping") 
		is_jumping = true
	else:
		coyote_timer = coyote_time
		current_anim = "default"
		is_jumping = false

	# jumping
	if Input.is_action_pressed("up_arrow") and coyote_timer > 0:
		velocity.y = jump_velocity
		coyote_timer = 0.0

	# horizontal movement
	var direction = Input.get_axis("left_arrow", "right_arrow")
	if direction:
		speed = move_toward(speed, MAX_SPEED, 100)
		velocity.x = direction * speed
		if is_jumping == false:
			current_anim = "run"
		if this_player_alive == true:
			if velocity.x < 0:
				$AnimatedSprite2D.flip_h = true
			else:
				$AnimatedSprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, speed * 3)
		speed = move_toward(speed, 0, 300)
	
	if this_player_alive == true:
		move_and_slide()
		$AnimatedSprite2D.play(current_anim)
	
#	Out of bounds kill
	if position.y > 10000 or position.x > 10000:
		death()

func death():
#	we check if both are dead, then call scene reload:
	if ($"../DeathTimerLabel".got_player_alive == false):
		get_tree().reload_current_scene()
	else:
		print("player died.")
		$AnimatedSprite2D.play("dead")
		$DeathTimer.start(20)
		this_player_alive = false

#	if at least one player is alive, then we change to a dead sprite,
#	set a timer for 30 seconds for the other player to survive through, 
#	and then return the dead player to the campfire.

func revive():
	this_player_alive = true
	$DeathTimer.stop()

func _on_death_timer_timeout():
	$"../DeathTimerLabel".got_player_alive = false
	self.queue_free()
