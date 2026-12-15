class_name SectorTitle
extends CanvasLayer

# Se emite cuando el título termina de desvanecerse
signal title_finished

# Duración en segundos de la aparición y del desvanecimiento del título
const FADE_TIME: float = 0.5

# Tiempo en segundos que el título permanece visible
const HOLD_TIME: float = 3.0

# Nombre del sector que se muestra (se configura desde el Inspector)
@export var sector_name: String = ""

# Etiqueta donde se muestra el título
@onready var title_label: Label = $EtiquetaTitulo

func _ready() -> void:
	# Muestra el título al iniciar la escena
	show_title()

func show_title() -> void:
	# Escribe el nombre del sector y deja la etiqueta transparente
	title_label.text = sector_name
	title_label.modulate.a = 0.0

	# Aparece, espera y se desvanece
	var tween: Tween = create_tween()
	tween.tween_property(title_label, "modulate:a", 1.0, FADE_TIME)
	tween.tween_interval(HOLD_TIME)
	tween.tween_property(title_label, "modulate:a", 0.0, FADE_TIME)
	tween.finished.connect(_on_tween_finished)

func _on_tween_finished() -> void:
	# Avisa que el título terminó de desvanecerse
	title_finished.emit()
