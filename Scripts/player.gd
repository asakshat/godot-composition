extends CharacterBody2D
class_name Player
@onready var input_component: InputComponent = %InputComponent
@onready var top_down_movement_component: TopDownMovementComponent = %TopDownMovementComponent

func _physics_process(delta: float) -> void:
	input_component.update()
	top_down_movement_component.direction = input_component.move_dir
	top_down_movement_component.tick(delta)
