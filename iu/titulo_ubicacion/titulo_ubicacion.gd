extends CanvasLayer

# Duración en segundos de la aparición y del desvanecimiento
const FADE_TIME: float = 0.5

# Tiempo en segundos que el texto permanece visible
const HOLD_TIME: float = 4.0

# Título grande del sector: el título de ubicación espera a que termine (se asigna desde el Inspector)
@export var sector_title: SectorTitle

# Contenedor con las dos etiquetas (se desvanece completo)
@onready var container: VBoxContainer = $Contenedor

# Etiqueta del título (lugar específico)
@onready var title_label: Label = $Contenedor/EtiquetaTitulo

# Etiqueta del subtítulo (sector)
@onready var subtitle_label: Label = $Contenedor/EtiquetaSubtitulo

# Animación en curso (se guarda para cancelarla si llega otro aviso)
var fade_tween: Tween

# Último lugar mostrado (evita repetir el aviso si el lugar no cambió)
var current_location: String = ""

# Indica si el título grande del sector todavía se está mostrando
var is_waiting_sector_title: bool = false

# Lugar y sector que quedaron pendientes mientras se muestra el título grande
var pending_location: String = ""
var pending_sector: String = ""
var has_pending: bool = false

func _ready() -> void:
	# Deja el contenedor transparente hasta el primer aviso
	container.modulate.a = 0.0

	# Si hay título grande, espera a que termine antes de mostrar el lugar
	if sector_title != null:
		is_waiting_sector_title = true
		sector_title.title_finished.connect(_on_sector_title_finished)

	# Escucha a todas las zonas de ubicación del nivel
	for zone in get_tree().get_nodes_in_group("zona_ubicacion"):
		if zone is LocationZone:
			zone.player_entered.connect(_on_player_entered)

func show_location(location_name: String, sector_name: String) -> void:
	# Cancela la animación anterior si todavía está en curso
	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	# Escribe el lugar y el sector, y deja el contenedor transparente
	title_label.text = location_name
	subtitle_label.text = sector_name
	container.modulate.a = 0.0

	# Aparece, espera y se desvanece
	fade_tween = create_tween()
	fade_tween.tween_property(container, "modulate:a", 1.0, FADE_TIME)
	fade_tween.tween_interval(HOLD_TIME)
	fade_tween.tween_property(container, "modulate:a", 0.0, FADE_TIME)

func _on_player_entered(location_name: String, sector_name: String) -> void:
	# Ignora el aviso si el lugar no cambió
	if location_name == current_location:
		return
	current_location = location_name

	# Si el título grande sigue visible, deja el aviso pendiente
	if is_waiting_sector_title:
		pending_location = location_name
		pending_sector = sector_name
		has_pending = true
		return

	show_location(location_name, sector_name)

func _on_sector_title_finished() -> void:
	# El título grande terminó: muestra el lugar que quedó pendiente
	is_waiting_sector_title = false
	if has_pending:
		has_pending = false
		show_location(pending_location, pending_sector)
