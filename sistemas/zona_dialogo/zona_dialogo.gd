class_name DialogueZone
extends Area2D

# Diálogo que se muestra al entrar (se configura desde el Inspector)
@export var dialogue: Dialogue

# Nombre de la bandera que recuerda que el diálogo ya se mostró (único por zona)
@export var flag_name: String = ""

# Subtítulos donde se muestra el diálogo (se asigna desde el Inspector)
@export var subtitles: DialogueSubtitles

func _ready() -> void:
	# Detecta cuando un cuerpo entra en la zona
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Ignora a quien no sea el Jugador
	if not body.is_in_group("jugador"):
		return

	# No hace nada si falta algún dato, si ya hay un diálogo mostrándose o si este ya se mostró
	if subtitles == null or dialogue == null or subtitles.is_playing or EstadoGlobal.get_flag(flag_name):
		return

	# Muestra el diálogo y recuerda que ya se mostró
	subtitles.play_dialogue(dialogue)
	EstadoGlobal.set_flag(flag_name)
