class_name MovingPlatform
extends AnimatableBody2D

# Mitad del lado de la plataforma en píxeles (la plataforma mide 128 × 128)
const HALF_SIZE: float = 64.0

# Posición de los pies respecto al origen del personaje
const FEET_OFFSET: Vector2 = Vector2(0, 16)

# Mitad del tamaño de la colisión de los pies del personaje (24 × 16)
const FEET_HALF_SIZE: Vector2 = Vector2(12, 8)

# Desplazamiento del viaje desde el punto A hasta el punto B (en píxeles)
@export var travel_offset: Vector2 = Vector2(192, 0)

# Duración del viaje en segundos
@export var travel_time: float = 4.0

# Personaje principal (se asigna desde el Inspector)
@export var player: Node2D

# Personaje seguidor (se asigna desde el Inspector)
@export var follower: Node2D

# Punto A: posición inicial de la plataforma
var point_a: Vector2

# Punto B: posición final de la plataforma
var point_b: Vector2

# Indica si la plataforma está en el punto A
var is_at_a: bool = true

# Indica si la plataforma se está moviendo
var is_moving: bool = false

# Tween del viaje en curso (se guarda para poder cancelarlo al cargar una partida)
var travel_tween: Tween

# Barreras de los lados oeste y este (se abren solo cuando la plataforma está detenida en un extremo)
@onready var west_barrier: CollisionShape2D = $BarreraOeste
@onready var east_barrier: CollisionShape2D = $BarreraEste

# Estación de control que activa el viaje
@onready var station: ControlStation = $EstacionControl

func _ready() -> void:
	# Guarda los puntos A y B del viaje
	point_a = global_position
	point_b = point_a + travel_offset

	# Abre la barrera del lado donde está detenida la plataforma
	_update_barriers()

	# Escucha cuando se activa la estación
	station.activated.connect(_on_station_activated)

func get_save_data() -> Dictionary:
	# Devuelve el dato de la plataforma que se guarda: si está en el punto A o en el B
	return {
		"is_at_a": is_at_a,
	}

func apply_save_data(data: Dictionary) -> void:
	# Cancela cualquier viaje en curso
	if travel_tween != null and travel_tween.is_valid():
		travel_tween.kill()
	is_moving = false

	# Coloca la plataforma en el punto A o en el B según lo guardado
	is_at_a = data.get("is_at_a", true)
	global_position = point_a if is_at_a else point_b

	# Abre la barrera del lado donde quedó detenida la plataforma
	_update_barriers()

func _on_station_activated() -> void:
	# Ignora la orden si la plataforma ya se está moviendo
	if is_moving:
		return

	# Solo parte si el jugador y el seguidor están completamente encima; si no, lo avisa
	if not _is_on_platform(player) or not _is_on_platform(follower):
		_show_message("Jugador y Seguidor deben estar sobre la plataforma")
		return

	_start_travel()

func _show_message(text: String) -> void:
	# Envía el mensaje a la pantalla si hay un nodo de mensajes en la escena
	var screen_message: ScreenMessage = get_tree().get_first_node_in_group("mensaje_pantalla") as ScreenMessage
	if screen_message != null:
		screen_message.show_message(text)

func _is_on_platform(body: Node2D) -> bool:
	# Calcula la posición de los pies del personaje respecto al centro de la plataforma
	var feet_position: Vector2 = to_local(body.global_position + FEET_OFFSET)
	return absf(feet_position.x) <= HALF_SIZE - FEET_HALF_SIZE.x and absf(feet_position.y) <= HALF_SIZE - FEET_HALF_SIZE.y

func _start_travel() -> void:
	# Cierra todas las barreras durante el viaje
	is_moving = true
	_update_barriers()

	# Los personajes dejan de responder mientras viajan
	player.set_riding(true)
	follower.set_riding(true)

	# Mueve la plataforma hasta el otro extremo
	var destination: Vector2 = point_b if is_at_a else point_a
	travel_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	travel_tween.tween_method(_move_to, global_position, destination, travel_time).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	travel_tween.finished.connect(_on_travel_finished)

func _move_to(new_position: Vector2) -> void:
	# Mueve la plataforma y a quienes van encima el mismo desplazamiento
	var movement: Vector2 = new_position - global_position
	global_position = new_position
	player.global_position += movement
	follower.global_position += movement

func _on_travel_finished() -> void:
	# Registra el nuevo extremo, abre su barrera y devuelve el control a los personajes
	is_moving = false
	is_at_a = not is_at_a
	_update_barriers()
	player.set_riding(false)
	follower.set_riding(false)

func _update_barriers() -> void:
	# Oeste: abierta solo cuando está detenida en el punto A. Este: abierta solo cuando está detenida en el punto B
	west_barrier.set_deferred("disabled", not is_moving and is_at_a)
	east_barrier.set_deferred("disabled", not is_moving and not is_at_a)
