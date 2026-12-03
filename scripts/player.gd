extends CharacterBody2D

var speed:int
const MAX_SPEED:int = 500.0

var jump_velocity = -700.0
var got_player_alive = true

# coyote time allows players to jump for a set time after leaving ground
@export var coyote_time:float
var coyote_timer:float = 0

func _physics_process(delta):
	# gravity, snappier falling, coyote time check
	if not is_on_floor():
		velocity += get_gravity() * delta * 2
		coyote_timer -= delta
		$AnimatedSprite2D.play("jumping")
	else:
		coyote_timer = coyote_time
		$AnimatedSprite2D.play("default") 

	# jumping
	if Input.is_action_pressed("up_w") and coyote_timer > 0:
		velocity.y = jump_velocity
		coyote_timer = 0.0

	# horizontal movement
	var direction = Input.get_axis("left_a", "right_d")
	if direction:
		speed = move_toward(speed, MAX_SPEED, 100)
		velocity.x = direction * speed
		$AnimatedSprite2D.play("run")
		if velocity.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, speed * 3)
		speed = move_toward(speed, 0, 300)
		$AnimatedSprite2D.play("default")

	move_and_slide()

func Death():
#	we check if both are dead, then call scene reload:
	if (got_player_alive == false):
		get_tree().reload_current_scene()
#	if at least one player is alive, then we change to a dead sprite,
#	set a timer for 30 seconds for the other player to survive through, 
#	and then return the dead player to the campfire.
 
