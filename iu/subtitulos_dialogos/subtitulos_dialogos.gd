class_name DialogueSubtitles
extends CanvasLayer

# Se emite cuando termina de mostrarse el último diálogo
signal dialogue_finished

# Duración en segundos de la aparición y del desvanecimiento
const FADE_TIME: float = 0.3

# Contenedor con las dos etiquetas (se desvanece completo)
@onready var container: VBoxContainer = $Contenedor

# Etiqueta con el nombre de quien habla
@onready var speaker_label: Label = $Contenedor/EtiquetaHablante

# Etiqueta con el texto de la línea
@onready var text_label: Label = $Contenedor/EtiquetaTexto

# Indica si hay un diálogo mostrándose
var is_playing: bool = false

func _ready() -> void:
	# Deja los subtítulos transparentes hasta que se muestre un diálogo
	container.modulate.a = 0.0

func play_dialogue(dialogue: Dialogue) -> void:
	# Ignora la orden si no hay diálogo, si no tiene líneas o si ya se está mostrando uno
	if dialogue == null or dialogue.lines.is_empty() or is_playing:
		return
	is_playing = true

	# Escribe la primera línea y aparece
	_set_line(dialogue.lines[0])
	var fade_in: Tween = create_tween()
	fade_in.tween_property(container, "modulate:a", 1.0, FADE_TIME)
	await fade_in.finished

	# Muestra cada línea durante su tiempo (el juego sigue corriendo)
	for line: DialogueLine in dialogue.lines:
		_set_line(line)
		await get_tree().create_timer(line.duration, false).timeout

	# Se desvanece y avisa que terminó
	var fade_out: Tween = create_tween()
	fade_out.tween_property(container, "modulate:a", 0.0, FADE_TIME)
	await fade_out.finished
	is_playing = false
	dialogue_finished.emit()

func _set_line(line: DialogueLine) -> void:
	# Escribe el hablante y el texto de la línea
	speaker_label.text = line.speaker
	text_label.text = line.text
