extends Node
class_name InputComponent

var move_dir: Vector2 = Vector2.ZERO
var jump_pressed: bool = false
var hurt_pressed: bool = false
var heal_pressed: bool = false

func update() -> void:
	move_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	jump_pressed = Input.is_action_just_pressed("jump")
	hurt_pressed = Input.is_action_just_pressed("test_hurt")
	heal_pressed = Input.is_action_just_pressed("test_heal")
