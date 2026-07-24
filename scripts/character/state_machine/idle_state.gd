extends State

@export var move_state: State
@export var jump_state: State
@export var fall_state: State 
# Called when the node enters the scene tree for the first time.
func enter() -> void:
	print("Idling....")

func exit() -> void:
	#pass # Replace with function body.
	print("Changing State....")

func process_input(event: InputEvent) -> State:
	if event:
		if event.is_action_pressed("jump"):
			return jump_state
		else:
			return move_state
	else:
		return null

func process_physics(delta: float) -> State:
	if !character.is_on_floor():
		return fall_state
	return null # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process_frame(delta: float) -> State:
	return null
