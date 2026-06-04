extends Node
class_name TopDownMovementComponent
@export var body: CharacterBody2D
@export var speed: float = 200
@export var sprite: Sprite2D

var direction: Vector2 = Vector2.ZERO
var stats: CharacterStats


func _ready() -> void:
	stats = get_parent().stats

func tick(_delta: float) -> void:
	if body == null:
		return
		
	body.velocity = direction * stats.move_speed
	body.move_and_slide()
	flip_sprite()


func flip_sprite() -> void:
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true
