extends CharacterBody2D
class_name Player

@export var stats: PlayerStats

@onready var input_component: InputComponent = %InputComponent
@onready var top_down_movement_component: TopDownMovementComponent = %TopDownMovementComponent
@onready var health_component: HealthComponent = %HealthComponent

func _ready() -> void:
	health_component.died.connect(_on_died)

func _physics_process(delta: float) -> void:
	input_component.update()
	top_down_movement_component.direction = input_component.move_dir
	top_down_movement_component.tick(delta)
	take_damage(10.0)
	heal(10.0)

func take_damage(amount) -> void:
	if input_component.hurt_pressed:
		health_component.damage(amount)

func heal(amount) -> void:
	if input_component.heal_pressed:
		health_component.heal(amount)

func _on_died() -> void:
	print("Player died")
