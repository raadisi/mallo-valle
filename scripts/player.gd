extends CharacterBody2D

var speed = 300.0
var jump_velocity = -800.0

# coyote time allows players to jump for a set time after leaving ground
@export var coyote_time:float
var coyote_timer:float = 0

func _physics_process(delta):
	# gravity, snappier falling, coyote time check
	if not is_on_floor():
		velocity += get_gravity() * delta * 2
		coyote_timer -= delta
	else:
		coyote_timer = coyote_time 

	# jumping
	if Input.is_action_pressed("up_w") and coyote_timer > 0:
		velocity.y = jump_velocity
		coyote_timer = 0.0

	# horizontal movement
	var direction = Input.get_axis("left_a", "right_d")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
