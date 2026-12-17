class_name PauseMenu
extends CanvasLayer

# Tamaño de la fuente del título de cada elemento de una lista (habilidad u objeto)
const ENTRY_TITLE_FONT_SIZE: int = 18

# Tamaño de la fuente de la descripción de cada elemento de una lista
const ENTRY_DESCRIPTION_FONT_SIZE: int = 14

# Panel con el menú principal (Continuar, Condición, Habilidades y Objetos)
@onready var main_panel: PanelContainer = $Centro/Panel

# Panel del submenú Condición
@onready var condition_panel: PanelContainer = $Centro/PanelCondicion

# Panel del submenú Habilidades
@onready var abilities_panel: PanelContainer = $Centro/PanelHabilidades

# Panel del submenú Objetos
@onready var items_panel: PanelContainer = $Centro/PanelObjetos

# Botón Continuar (recibe el foco al abrir el menú)
@onready var continue_button: Button = $Centro/Panel/MenuPrincipal/BotonContinuar

# Botón Condición
@onready var condition_button: Button = $Centro/Panel/MenuPrincipal/BotonCondicion

# Botón Habilidades
@onready var abilities_button: Button = $Centro/Panel/MenuPrincipal/BotonHabilidades

# Botón Objetos
@onready var items_button: Button = $Centro/Panel/MenuPrincipal/BotonObjetos

# Etiqueta con el nombre del personaje
@onready var name_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaNombre

# Etiqueta con la salud del personaje
@onready var health_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaSalud

# Etiqueta con los estados alterados del personaje
@onready var status_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaEstados

# Contenedor donde se agregan las habilidades
@onready var abilities_container: VBoxContainer = $Centro/PanelHabilidades/ContenidoHabilidades

# Contenedor donde se agregan los objetos
@onready var items_container: VBoxContainer = $Centro/PanelObjetos/ContenidoObjetos

func _ready() -> void:
	# Pausa el juego mientras el menú está abierto
	get_tree().paused = true

	# Escucha cuando se pulsan los botones
	continue_button.pressed.connect(close_menu)
	condition_button.pressed.connect(_open_condition)
	abilities_button.pressed.connect(_open_abilities)
	items_button.pressed.connect(_open_items)

	# Da foco al botón Continuar para usar el menú con teclado
	continue_button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	# Con Escape, vuelve al menú principal si hay un submenú abierto; si no, cierra el menú
	if event.is_action_pressed("pausa"):
		get_viewport().set_input_as_handled()
		if condition_panel.visible:
			_close_condition()
		elif abilities_panel.visible:
			_close_abilities()
		elif items_panel.visible:
			_close_items()
		else:
			close_menu()

func close_menu() -> void:
	# Reanuda el juego y elimina el menú
	get_tree().paused = false
	queue_free()

func _open_condition() -> void:
	# Lee los datos del Jugador y los muestra
	var data: CharacterData = EstadoGlobal.player_data
	name_label.text = data.character_name
	health_label.text = "Salud: %d / %d" % [data.current_health, data.max_health]
	status_label.text = "Estados: " + _get_status_text(data)

	# Cambia del menú principal al submenú Condición
	main_panel.hide()
	condition_panel.show()

func _close_condition() -> void:
	# Vuelve al menú principal y devuelve el foco al botón Condición
	condition_panel.hide()
	main_panel.show()
	condition_button.grab_focus()

func _open_abilities() -> void:
	# Quita las habilidades que se mostraron la vez anterior
	_clear_container(abilities_container)

	# Agrega el nombre y la descripción de cada habilidad del Jugador
	for ability: Ability in EstadoGlobal.player_data.abilities:
		_add_entry(abilities_container, ability.ability_name, ability.description)

	# Cambia del menú principal al submenú Habilidades
	main_panel.hide()
	abilities_panel.show()

func _close_abilities() -> void:
	# Vuelve al menú principal y devuelve el foco al botón Habilidades
	abilities_panel.hide()
	main_panel.show()
	abilities_button.grab_focus()

func _open_items() -> void:
	# Quita los objetos que se mostraron la vez anterior
	_clear_container(items_container)

	# Si el inventario está vacío, lo avisa
	if EstadoGlobal.inventory.is_empty():
		var empty_label: Label = Label.new()
		empty_label.text = "Sin objetos"
		items_container.add_child(empty_label)

	# Agrega el nombre, la cantidad y la descripción de cada objeto del inventario
	for key in EstadoGlobal.inventory:
		var item_id: String = key
		var item: Item = EstadoGlobal.get_item_data(item_id)
		var count: int = EstadoGlobal.get_item_count(item_id)
		_add_entry(items_container, "%s x%d" % [item.item_name, count], item.description)

	# Cambia del menú principal al submenú Objetos
	main_panel.hide()
	items_panel.show()

func _close_items() -> void:
	# Vuelve al menú principal y devuelve el foco al botón Objetos
	items_panel.hide()
	main_panel.show()
	items_button.grab_focus()

func _clear_container(container: VBoxContainer) -> void:
	# Elimina todo lo que se agregó a la lista la vez anterior
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()

func _add_entry(container: VBoxContainer, title: String, description: String) -> void:
	# Agrega el título del elemento
	var title_label: Label = Label.new()
	title_label.text = title
	title_label.add_theme_font_size_override("font_size", ENTRY_TITLE_FONT_SIZE)
	container.add_child(title_label)

	# Si no tiene descripción, no agrega la segunda etiqueta
	if description.is_empty():
		return

	# Agrega la descripción del elemento
	var description_label: Label = Label.new()
	description_label.text = description
	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description_label.add_theme_font_size_override("font_size", ENTRY_DESCRIPTION_FONT_SIZE)
	container.add_child(description_label)

func _get_status_text(data: CharacterData) -> String:
	# Devuelve «Normal» si no hay estados alterados
	if data.status_effects.is_empty():
		return "Normal"

	# Une los nombres en español de los estados alterados
	var names: Array[String] = []
	for effect in data.status_effects:
		names.append(StatusEffect.NAMES[effect])
	return ", ".join(names)
