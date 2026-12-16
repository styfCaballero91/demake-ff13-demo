extends Node

# Carpeta con los datos de cada objeto (un archivo por objeto, con el id como nombre)
const ITEMS_PATH: String = "res://datos/objetos/"

# Inventario del personaje: id del objeto -> cantidad
var inventory: Dictionary = {}

# Banderas del juego: nombre de la bandera -> verdadero o falso
var flags: Dictionary = {}

# Datos del Jugador: salud, estados alterados y habilidades
var player_data: CharacterData = CharacterData.new()

func _ready() -> void:
	# El Jugador empieza con las dos habilidades de muestra
	player_data.add_ability(preload("res://datos/habilidad_ataque.tres"))
	player_data.add_ability(preload("res://datos/habilidad_ataque_circular.tres"))

# Agrega objetos al inventario
func add_item(item_id: String, amount: int = 1) -> void:
	inventory[item_id] = get_item_count(item_id) + amount

# Devuelve cuántas unidades del objeto hay en el inventario
func get_item_count(item_id: String) -> int:
	return inventory.get(item_id, 0)

# Indica si el inventario tiene al menos una unidad del objeto
func has_item(item_id: String) -> bool:
	return get_item_count(item_id) > 0

# Devuelve los datos del objeto (nombre y descripción) a partir de su id
func get_item_data(item_id: String) -> Item:
	# Busca el archivo del objeto en la carpeta de objetos
	var path: String = ITEMS_PATH + item_id + ".tres"
	if ResourceLoader.exists(path):
		var item: Item = load(path) as Item
		if item != null:
			return item

	# Si no existe el archivo, crea un objeto que usa el id como nombre
	var fallback: Item = Item.new()
	fallback.item_name = item_id
	return fallback

# Activa o desactiva una bandera
func set_flag(flag_name: String, value: bool = true) -> void:
	flags[flag_name] = value

# Devuelve el valor de una bandera (falso si no existe)
func get_flag(flag_name: String) -> bool:
	return flags.get(flag_name, false)
