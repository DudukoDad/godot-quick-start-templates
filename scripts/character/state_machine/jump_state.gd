extends State
@export var idle_state: State 
@export var move_state: State 
@export var fall_state: State 
func enter() -> void:
	#character.jump()
	print("jump")

func exit() -> void:
	pass # Replace with function body.
# Called when the node enters the scene tree for the first time.

func process_physics(delta: float) -> State:
	#print(character.velocity.y)
	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)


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
	character.jump()
	if character.velocity.y <= 0:
		return fall_state

	return null
