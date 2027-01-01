extends CharacterBody2D

var speed:int
const MAX_SPEED:int = 500.0

var jump_velocity = -700.0
var is_jumping = false
var current_anim = "default"
var death_timer

var this_player_conscious = true
signal player_death

# coyote time allows players to jump for a set time after leaving ground
@export var coyote_time:float
var coyote_timer:float = 0

func _ready():
	add_to_group("players")

func _physics_process(delta):
	# gravity, snappier falling, coyote time check
	if not is_on_floor():
		velocity += get_gravity() * delta * 2
		coyote_timer -= delta
		current_anim = "jumping"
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
		if this_player_conscious == true:
			if velocity.x < 0:
				$AnimatedSprite2D.flip_h = true
			else:
				$AnimatedSprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, (speed+3) * 3) # extra +3 prevents no friction (had a bug where bumping the ceiling would let him slide)
		speed = move_toward(speed, 0, 300)
	
	if this_player_conscious == true:
		move_and_slide()
		$AnimatedSprite2D.play(current_anim)
	else:
		$AnimatedSprite2D.play("dead")
		if $DeathTimer.is_stopped() == false:
			death_timer = int($DeathTimer.get_time_left())
	
#	Out of bounds kill
	if position.y > 10000 or position.x > 10000:
		_on_death_timer_timeout() # called directly because the player is off the map and can't be revived

func knockout():
	$DeathTimer.start(16)
	this_player_conscious = false
	$"../Camera2D/EssentialUI/DeathTimerLabel".visible = true

func revive():
	this_player_conscious = true
	$DeathTimer.stop()

func _on_death_timer_timeout():
	$"../Camera2D/EssentialUI/DeathTimerLabel".got_player_alive = false
	$"../Camera2D/EssentialUI/DeathTimerLabel".visible = true # needed to add this because i call this directly for instakills
	player_death.emit()
	self.queue_free()

func _on_body_entered(body):
	for node in get_tree().get_nodes_in_group("players"):
		if body == node && this_player_conscious == false:
			revive()
