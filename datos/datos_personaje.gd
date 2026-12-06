class_name CharacterData
extends Resource

# Salud máxima del personaje (valor provisional)
var max_health: int = 100

# Salud actual del personaje
var current_health: int = 100

# Estados alterados que el personaje tiene activos
var status_effects: Array[StatusEffect.Type] = []

# Habilidades que el personaje puede aplicar en combate
var abilities: Array[Ability] = []

func set_health(value: int) -> void:
	# Cambia la salud actual sin salir del rango de 0 a la salud máxima
	current_health = clampi(value, 0, max_health)

func add_status(effect: StatusEffect.Type) -> void:
	# Agrega el estado alterado si el personaje aún no lo tiene
	if not status_effects.has(effect):
		status_effects.append(effect)

func remove_status(effect: StatusEffect.Type) -> void:
	# Quita el estado alterado si el personaje lo tiene
	status_effects.erase(effect)

func has_status(effect: StatusEffect.Type) -> bool:
	# Indica si el personaje tiene el estado alterado
	return status_effects.has(effect)

func add_ability(ability: Ability) -> void:
	# Agrega la habilidad si el personaje aún no la tiene
	if not abilities.has(ability):
		abilities.append(ability)

func has_ability(ability: Ability) -> bool:
	# Indica si el personaje tiene la habilidad
	return abilities.has(ability)
