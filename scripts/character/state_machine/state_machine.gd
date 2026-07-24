extends Node
class_name StateMachine

@export 
var character: CharacterBody3D
@export 
var default_state: State
@export
var states: Dictionary = {}
var current_state: State

func _ready() -> void:
	change_state(default_state)
	for state in self.get_children():
		states[state.name] = state
		#state.character = character
		

func change_state(new_state: State) -> void:
	if current_state:
		current_state.exit()
	current_state = new_state
	new_state.enter()

# Called every frame. 'delta' is the elapsed time since the previous frame.
#
func _physics_process(delta: float) -> void:
	var new_state = current_state.process_physics(delta)
	if new_state:
		change_state(new_state)
	
func _input(event: InputEvent) -> void:
	var new_state = current_state.process_input(event)
	if new_state:
		change_state(new_state)

func _process(delta: float) -> void:
	var new_state = current_state.process_frame(delta)
	if new_state:
		change_state(new_state)
		
	
