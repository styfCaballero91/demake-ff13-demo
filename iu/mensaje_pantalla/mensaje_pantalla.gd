class_name ScreenMessage
extends CanvasLayer

# Duración en segundos de la aparición y del desvanecimiento
const FADE_TIME: float = 0.3

# Tiempo en segundos que el mensaje permanece visible
const HOLD_TIME: float = 3.0

# Etiqueta donde se muestra el mensaje
@onready var message_label: Label = $EtiquetaMensaje

# Animación en curso (se guarda para cancelarla si llega otro mensaje)
var fade_tween: Tween

func _ready() -> void:
	# Se agrega al grupo para que otros scripts puedan encontrarlo y enviarle mensajes
	add_to_group("mensaje_pantalla")

	# Deja la etiqueta transparente hasta el primer mensaje
	message_label.modulate.a = 0.0

func show_message(text: String) -> void:
	# Cancela la animación anterior: el mensaje nuevo reemplaza al anterior
	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	# Escribe el mensaje y deja la etiqueta transparente
	message_label.text = text
	message_label.modulate.a = 0.0

	# Aparece, espera y se desvanece
	fade_tween = create_tween()
	fade_tween.tween_property(message_label, "modulate:a", 1.0, FADE_TIME)
	fade_tween.tween_interval(HOLD_TIME)
	fade_tween.tween_property(message_label, "modulate:a", 0.0, FADE_TIME)
