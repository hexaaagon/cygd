extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -250.0
const MAX_JUMPS = 2  # Ground jump + 1 double jump

@onready var animated_sprite = $AnimatedSprite2D
@onready var coyote_timer: Timer = $CoyoteTimer

var jumps_left = MAX_JUMPS

func _physics_process(delta: float) -> void:
	# Apply gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Reset jumps when on floor
	if is_on_floor():
		jumps_left = MAX_JUMPS

	# Handle jump (press once for each jump)
	if Input.is_action_just_pressed("jump") and jumps_left > 0 and not Killzone.is_dying:
		velocity.y = JUMP_VELOCITY

		# Animation for jump types
		if jumps_left == MAX_JUMPS and not Killzone.is_dying: # first jump
			animated_sprite.play("jump")
		else: # second jump
			animated_sprite.play("roll")

		jumps_left -= 1

	# Get movement direction: -1, 0, 1
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip sprite based on direction
	if Killzone.is_dying:
		pass
	elif direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	# Play ground animations
	if is_on_floor() and not Killzone.is_dying:
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		# Only override if not mid-roll
		if animated_sprite.animation != "roll":
			animated_sprite.play("jump")
	
	# Apply movement
	if Killzone.is_dying:
		pass
	elif direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
