extends Node


@export var initial_scene: StringName 


func _ready() -> void:
	SceneLoader.load_scene(initial_scene)
