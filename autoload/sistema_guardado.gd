extends Node

# Ruta del archivo de la partida guardada (carpeta de datos de usuario)
const SAVE_PATH: String = "user://partida.dat"

func save_game() -> bool:
	# Busca al Jugador, al Seguidor y a la plataforma móvil en la escena actual
	var player: Node = get_tree().get_first_node_in_group("jugador")
	var follower: Node = get_tree().get_first_node_in_group("seguidor")
	var platform: Node = get_tree().get_first_node_in_group("plataforma_movil")

	# Si falta alguno, avisa que falló
	if player == null or follower == null or platform == null:
		return false

	# Reúne los datos que se guardan
	var data: Dictionary = {
		"inventory": EstadoGlobal.inventory,
		"flags": EstadoGlobal.flags,
		"player_data": EstadoGlobal.player_data.to_dict(),
		"player": player.get_save_data(),
		"follower": follower.get_save_data(),
		"platform": platform.get_save_data(),
	}

	# Abre el archivo para escribir. Si no se puede abrir, avisa que falló
	var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		return false

	# Escribe los datos en el archivo
	file.store_var(data)
	return true

func has_save() -> bool:
	# Indica si existe una partida guardada
	return FileAccess.file_exists(SAVE_PATH)

func load_game() -> bool:
	# Si no hay partida guardada, avisa que falló sin cambiar nada
	if not has_save():
		return false

	# Abre el archivo para leer. Si no se puede abrir, avisa que falló
	var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return false

	# Lee los datos del archivo
	var loaded: Variant = file.get_var()

	# Si el archivo está dañado, avisa que falló sin cambiar nada
	if not loaded is Dictionary:
		return false
	var data: Dictionary = loaded

	# Si falta algún dato o no tiene el formato esperado, avisa que falló sin cambiar nada
	for key in ["inventory", "flags", "player_data", "player", "follower", "platform"]:
		if not data.has(key) or not data[key] is Dictionary:
			return false

	# Busca al Jugador, al Seguidor y a la plataforma móvil en la escena actual
	var player: Node = get_tree().get_first_node_in_group("jugador")
	var follower: Node = get_tree().get_first_node_in_group("seguidor")
	var platform: Node = get_tree().get_first_node_in_group("plataforma_movil")

	# Si falta alguno, avisa que falló sin cambiar nada
	if player == null or follower == null or platform == null:
		return false

	# Restaura inventario, banderas y datos del personaje
	EstadoGlobal.inventory = data["inventory"]
	EstadoGlobal.flags = data["flags"]
	EstadoGlobal.player_data.from_dict(data["player_data"])

	# Restaura la plataforma, luego al Jugador y al final al Seguidor (que usa la posición del Jugador)
	platform.apply_save_data(data["platform"])
	player.apply_save_data(data["player"])
	follower.apply_save_data(data["follower"])
	return true
