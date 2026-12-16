class_name PauseMenu
extends CanvasLayer

# Botón Continuar (recibe el foco al abrir el menú)
@onready var continue_button: Button = $Centro/Panel/MenuPrincipal/BotonContinuar

func _ready() -> void:
	# Pausa el juego mientras el menú está abierto
	get_tree().paused = true

	# Escucha cuando se pulsa Continuar
	continue_button.pressed.connect(close_menu)

	# Da foco al botón Continuar para usar el menú con teclado
	continue_button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	# Cierra el menú al presionar Escape
	if event.is_action_pressed("pausa"):
		get_viewport().set_input_as_handled()
		close_menu()

func close_menu() -> void:
	# Reanuda el juego y elimina el menú
	get_tree().paused = false
	queue_free()
