extends Node
class_name PlatformerMovementComponent
@export var body: CharacterBody2D
@export var speed: float = 400
@export var jump_velocity: float = -400.0
@export var gravity: float = 980.0
var direction: Vector2 = Vector2.ZERO
var wants_jump: bool = false

func tick(delta: float) -> void:
	if body == null:
		return
		
	if not body.is_on_floor():
		body.velocity.y += gravity * delta
		
	if wants_jump and body.is_on_floor():
		body.velocity.y = jump_velocity
		
	wants_jump = false
	body.velocity.x = direction.x * speed  
	body.move_and_slide()
