extends State
@export var idle_state: State 
@export var move_state: State 
@export var fall_state: State 
func enter():
	print("falling....")

func process_physics(delta: float) -> State:
	if character.is_on_floor():
		if character.velocity.x != 0 and character.velocity.z !=0:
			return move_state
		else:
			return idle_state
	
	character.current_speed = lerp(character.current_speed, character.target_speed, delta * character.stats.acceleration)* character.stats.air_control
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	var direction: Vector3 = (character.head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	character.move(direction, input_dir, delta)
	return null
