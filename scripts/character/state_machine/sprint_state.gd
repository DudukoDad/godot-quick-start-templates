extends State

@export var idle_state: State
@export var jump_state: State
@export var fall_state: State
@export var move_state: State

func enter() -> void:
	character.target_speed = character.stats.sprint_speed
	print("sprinting....")

func exit() -> void:
	character.target_speed = character.stats.move_speed

func process_input(event: InputEvent) -> State:
	if event.is_action_released("sprint"):
		return move_state
	if event.is_action_pressed("jump"):
		return jump_state

	return null

func process_physics(delta: float) -> State:
	# Falling transition
	if not character.is_on_floor():
		return fall_state

	# Movement input
	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)

	# No movement input → idle
	if input_dir == Vector2.ZERO:
		return idle_state

	# Accelerate
	character.current_speed = lerp(
		character.current_speed,
		character.target_speed,
		delta * character.stats.acceleration
	)

	# Convert input to world direction
	var direction: Vector3 = (
		character.head.global_transform.basis *
		Vector3(input_dir.x, 0, input_dir.y)
	).normalized()

	character.move(direction, input_dir, delta)

	return null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process_frame(delta: float) -> State:
	return null
