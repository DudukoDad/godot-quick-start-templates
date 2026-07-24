extends Node

@export var play_button: Button
@export var first_level: StringName
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_button.pressed.connect(_on_button_pressed)
	
func _on_button_pressed() -> void:
	SceneLoader.load_scene(first_level)
