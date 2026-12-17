class_name PauseMenu
extends CanvasLayer

# Panel con el menú principal (Continuar, Condición, Habilidades y Objetos)
@onready var main_panel: PanelContainer = $Centro/Panel

# Panel del submenú Condición
@onready var condition_panel: PanelContainer = $Centro/PanelCondicion

# Botón Continuar (recibe el foco al abrir el menú)
@onready var continue_button: Button = $Centro/Panel/MenuPrincipal/BotonContinuar

# Botón Condición
@onready var condition_button: Button = $Centro/Panel/MenuPrincipal/BotonCondicion

# Etiqueta con el nombre del personaje
@onready var name_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaNombre

# Etiqueta con la salud del personaje
@onready var health_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaSalud

# Etiqueta con los estados alterados del personaje
@onready var status_label: Label = $Centro/PanelCondicion/ContenidoCondicion/EtiquetaEstados

func _ready() -> void:
	# Pausa el juego mientras el menú está abierto
	get_tree().paused = true

	# Escucha cuando se pulsan los botones
	continue_button.pressed.connect(close_menu)
	condition_button.pressed.connect(_open_condition)

	# Da foco al botón Continuar para usar el menú con teclado
	continue_button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	# Con Escape, vuelve al menú principal si hay un submenú abierto; si no, cierra el menú
	if event.is_action_pressed("pausa"):
		get_viewport().set_input_as_handled()
		if condition_panel.visible:
			_close_condition()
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

func _get_status_text(data: CharacterData) -> String:
	# Devuelve «Normal» si no hay estados alterados
	if data.status_effects.is_empty():
		return "Normal"

	# Une los nombres en español de los estados alterados
	var names: Array[String] = []
	for effect in data.status_effects:
		names.append(StatusEffect.NAMES[effect])
	return ", ".join(names)
