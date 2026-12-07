extends CanvasLayer

# Etiqueta donde se muestran los mensajes
@onready var message_label: Label = $Centro/Panel/Contenedor/EtiquetaMensaje

# Botón Guardar (recibe el foco al abrir el menú)
@onready var save_button: Button = $Centro/Panel/Contenedor/BotonGuardar

# Botón Cargar
@onready var load_button: Button = $Centro/Panel/Contenedor/BotonCargar

# Botón Cerrar
@onready var close_button: Button = $Centro/Panel/Contenedor/BotonCerrar

func _ready() -> void:
	# Pausa el juego mientras el menú está abierto
	get_tree().paused = true

	# Escucha cuando se pulsan los botones Guardar, Cargar y Cerrar
	save_button.pressed.connect(_on_save_pressed)
	load_button.pressed.connect(_on_load_pressed)
	close_button.pressed.connect(close_menu)

	# Da foco al botón Guardar para usar el menú con teclado
	save_button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	# Cierra el menú al presionar Escape
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		close_menu()

func _on_save_pressed() -> void:
	# Guarda la partida y muestra el resultado
	if SistemaGuardado.save_game():
		message_label.text = "Partida guardada"
	else:
		message_label.text = "No se pudo guardar la partida"

func _on_load_pressed() -> void:
	# Carga la partida y muestra el resultado
	if SistemaGuardado.load_game():
		message_label.text = "Partida cargada"
	else:
		message_label.text = "No hay partida guardada"

func close_menu() -> void:
	# Reanuda el juego y elimina el menú
	get_tree().paused = false
	queue_free()
