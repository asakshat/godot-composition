extends Node
class_name TopDownMovementComponent
@export var body: CharacterBody2D
@export var speed: float = 200

var direction: Vector2 = Vector2.ZERO

func tick(_delta: float) -> void:
	if body == null:
		return
		
	body.velocity = direction * speed
	body.move_and_slide()
