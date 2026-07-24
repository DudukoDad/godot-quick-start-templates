extends State
@export var idle_state: State 
@export var move_state: State 
@export var fall_state: State 
func enter() -> void:
	character.jump()
	print("jump")

func exit() -> void:
	pass # Replace with function body.
# Called when the node enters the scene tree for the first time.

func process_physics(delta: float) -> State:
	print(character.velocity.y)
	if character.velocity.y <= 0:
		return fall_state

	return null
