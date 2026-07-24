extends Node
class_name State

@export
var animation_name: String
@export
var character: CharacterBody3D
var state_machine: StateMachine
func _ready() -> void:
	state_machine = get_parent()
# Called when the node enters the scene tree for the first time.
func enter() -> void:
	pass # Replace with function body.

func exit() -> void:
	pass # Replace with function body.

func process_input(event: InputEvent) -> State:
	return null # Replace with function body.

func process_physics(delta: float) -> State:
	return null # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process_frame(delta: float) -> State:
	return null
