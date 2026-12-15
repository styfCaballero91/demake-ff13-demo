class_name LocationZone
extends Area2D

# Se emite cuando el Jugador entra en la zona (nombre del lugar y nombre del sector)
signal player_entered(location_name: String, sector_name: String)

# Nombre del lugar específico (se configura desde el Inspector)
@export var location_name: String = ""

# Nombre del sector que contiene al lugar (se configura desde el Inspector)
@export var sector_name: String = ""

func _ready() -> void:
	# Detecta cuando un cuerpo entra en la zona
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Avisa solo si quien entró es el Jugador
	if body.is_in_group("jugador"):
		player_entered.emit(location_name, sector_name)
