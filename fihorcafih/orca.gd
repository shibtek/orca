extends CharacterBody3D


var SPEED = 6.0
const walk = 6.0
const JUMP_VELOCITY = 6.5
var WEE = 1;
@export var cd := 2.0
@onready var cdtimer: Timer = $CooldownTimer

#func woahhwah(_delta: float) -> void:
	#if Input.is_action_pressed("dash") and cd.is_stopped():
		#pass
	



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	if Input.is_action_pressed("sprint"):
		SPEED = 12.5

#

	if Input.is_action_just_released("sprint"):
		
		SPEED = walk
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
