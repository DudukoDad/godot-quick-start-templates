extends CharacterBody3D

@export
var stats: CharacterStats
var current_speed: float = 0.0
var current_stamina: float 
var target_speed: float = 0.0
@export var SENSITIVITY:float = 0.001
@onready var camera = $Head/Camera3D
@onready var head = $Head

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
		
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	current_stamina = stats.stamina
	target_speed = stats.move_speed

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		head.rotate_y(event.relative.x * -SENSITIVITY)
		camera.rotate_x(event.relative.y * -SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-40), deg_to_rad(60))

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	move_and_slide()
	
func move(direction: Vector3, input_dir: Vector2, delta: float):
	#var target_speed = stats.move_speed
	var desired_velocity = input_dir * target_speed
	if is_on_floor():
		if direction:
			velocity.x = direction.x * current_speed
			velocity.z = direction.z * current_speed
		else:
			velocity.x = lerp(velocity.x, direction.x * current_speed, delta * 7.0)
			velocity.z = lerp(velocity.z, direction.z * current_speed, delta * 7.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * current_speed, delta * 2.0)
		velocity.z = lerp(velocity.z, direction.z * current_speed, delta * 2.0)

func apply_gravity(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta
		
func jump():
	if is_on_floor():
		velocity.y = stats.jump_velocity

func attack():
	push_error("Weapon.attack() not implemented!")
