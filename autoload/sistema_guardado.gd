extends Node

# Ruta del archivo de la partida guardada (carpeta de datos de usuario)
const SAVE_PATH: String = "user://partida.dat"

func save_game() -> bool:
	# Reúne los datos que se guardan
	var data: Dictionary = {
		"inventory": EstadoGlobal.inventory,
		"flags": EstadoGlobal.flags,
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
	var data: Variant = file.get_var()

	# Si el archivo está dañado o incompleto, avisa que falló sin cambiar nada
	if not data is Dictionary:
		return false
	if not data.has("inventory") or not data.has("flags"):
		return false
	if not data["inventory"] is Dictionary or not data["flags"] is Dictionary:
		return false

	# Restaura inventario y banderas
	EstadoGlobal.inventory = data["inventory"]
	EstadoGlobal.flags = data["flags"]
	return true
