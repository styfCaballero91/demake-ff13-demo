class_name JumpSign
extends Area2D

# Dirección del salto (se configura en el Inspector)
@export var jump_direction: Vector2 = Vector2.RIGHT

# Distancia del salto en píxeles (valor inicial, se ajusta al probar)
@export var jump_distance: float = 64.0

# Nivel de altura al aterrizar: 0 = en el suelo, 1 = encima de una plataforma
@export var target_elevation: int = 0

func _ready() -> void:
	# Detecta cuando un cuerpo entra en la zona de la señal
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Hace saltar al cuerpo si tiene la capacidad de saltar
	if body.has_method("start_jump"):
		body.start_jump(body.global_position + jump_direction.normalized() * jump_distance, target_elevation)
