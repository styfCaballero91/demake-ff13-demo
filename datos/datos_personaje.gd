class_name CharacterData
extends Resource

# Nombre del personaje (se muestra en el menú de pausa)
var character_name: String = "Jugador"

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

func to_dict() -> Dictionary:
	# Convierte los estados alterados a una lista de números
	var effects: Array = []
	for effect in status_effects:
		effects.append(effect)

	# Convierte las habilidades a una lista de rutas de archivo
	var ability_paths: Array = []
	for ability in abilities:
		ability_paths.append(ability.resource_path)

	# Devuelve todos los datos en un diccionario para guardarlos
	return {
		"max_health": max_health,
		"current_health": current_health,
		"status_effects": effects,
		"abilities": ability_paths,
	}

func from_dict(data: Dictionary) -> void:
	# Restaura la salud (usa la salud máxima si falta algún dato)
	max_health = data.get("max_health", 100)
	set_health(data.get("current_health", max_health))

	# Restaura los estados alterados
	status_effects.clear()
	for effect in data.get("status_effects", []):
		add_status(effect)

	# Restaura las habilidades cargando cada archivo guardado
	abilities.clear()
	for path in data.get("abilities", []):
		var ability: Ability = load(path) as Ability
		if ability != null:
			add_ability(ability)
