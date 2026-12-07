extends CharacterBody2D

# Estados posibles del personaje
enum State { IDLE, RUN, JUMP, RIDE }

# Se emite al empezar un salto (punto de partida, punto de aterrizaje y altura de aterrizaje)
signal jump_started(from_position: Vector2, landing_position: Vector2, landing_elevation: int)

# Se emite al terminar el salto
signal jump_finished

# Velocidad de movimiento en píxeles por segundo
const SPEED: float = 160.0

# Duración del salto en segundos
const JUMP_DURATION: float = 0.4

# Altura visual del salto en píxeles
const JUMP_HEIGHT: float = 16.0

# Última dirección hacia la que miró el personaje
var facing_direction: Vector2 = Vector2.DOWN

# Estado actual del personaje
var current_state: State = State.IDLE

# Nivel de altura actual: 0 = en el suelo, 1 = encima de una plataforma
var elevation: int = 0

# Sprite del personaje (se usa para dibujar el arco del salto)
@onready var visual: Sprite2D = $MarcadorVisual

func _ready() -> void:
	# Ajusta las colisiones según la altura inicial
	_update_collision_mask()

func _physics_process(_delta: float) -> void:
	# Lee la dirección desde las acciones de movimiento
	var direction: Vector2 = Input.get_vector("mover_izquierda", "mover_derecha", "mover_arriba", "mover_abajo")

	# Guarda la dirección solo si el personaje se está moviendo y no está saltando ni viajando
	if direction != Vector2.ZERO and current_state != State.JUMP and current_state != State.RIDE:
		facing_direction = direction

	# Ejecuta la lógica del estado actual
	match current_state:
		State.IDLE:
			_state_idle(direction)
		State.RUN:
			_state_run(direction)
		State.JUMP:
			_state_jump()
		State.RIDE:
			_state_ride()

func change_state(new_state: State) -> void:
	# Cambia el estado actual
	current_state = new_state

func start_jump(target_position: Vector2, target_elevation: int = 0) -> void:
	# Ignora la orden si el personaje ya está saltando
	if current_state == State.JUMP:
		return

	change_state(State.JUMP)
	velocity = Vector2.ZERO
	jump_started.emit(global_position, target_position, target_elevation)

	# Mueve al personaje hasta el punto de aterrizaje
	var move_tween: Tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	move_tween.tween_property(self, "global_position", target_position, JUMP_DURATION)
	move_tween.finished.connect(_on_jump_finished.bind(target_elevation))

	# Sube y baja el sprite para dibujar el arco del salto
	var arc_tween: Tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	arc_tween.tween_property(visual, "position:y", -JUMP_HEIGHT, JUMP_DURATION / 2.0).as_relative().set_ease(Tween.EASE_OUT)
	arc_tween.tween_property(visual, "position:y", JUMP_HEIGHT, JUMP_DURATION / 2.0).as_relative().set_ease(Tween.EASE_IN)

func set_riding(value: bool) -> void:
	# Activa o desactiva el viaje en plataforma: durante el viaje el personaje no responde al teclado
	velocity = Vector2.ZERO
	if value:
		change_state(State.RIDE)
	else:
		change_state(State.IDLE)

func set_elevation(value: int) -> void:
	# Cambia la altura y actualiza las colisiones según la nueva altura
	elevation = value
	_update_collision_mask()

func get_save_data() -> Dictionary:
	# Devuelve los datos del Jugador que se guardan: posición y altura
	return {
		"position": global_position,
		"elevation": elevation,
	}

func apply_save_data(data: Dictionary) -> void:
	# Coloca al personaje en la posición y la altura guardadas
	global_position = data.get("position", global_position)
	set_elevation(data.get("elevation", 0))

	# Lo deja en reposo y sin velocidad
	velocity = Vector2.ZERO
	change_state(State.IDLE)

func _on_jump_finished(landing_elevation: int) -> void:
	# Al aterrizar actualiza la altura y vuelve a reposo
	set_elevation(landing_elevation)
	change_state(State.IDLE)
	jump_finished.emit()

func _update_collision_mask() -> void:
	# Capa 5: plataformas (bloquean en el suelo). Capa 6: bordes (bloquean encima de una plataforma)
	set_collision_mask_value(5, elevation == 0)
	set_collision_mask_value(6, elevation == 1)

func _state_idle(direction: Vector2) -> void:
	# En reposo el personaje no se mueve
	velocity = Vector2.ZERO
	# Pasa a correr si hay dirección
	if direction != Vector2.ZERO:
		change_state(State.RUN)

func _state_run(direction: Vector2) -> void:
	# Aplica la velocidad y mueve al personaje
	velocity = direction * SPEED
	move_and_slide()
	# Vuelve a reposo si no hay dirección
	if direction == Vector2.ZERO:
		change_state(State.IDLE)

func _state_jump() -> void:
	# Durante el salto el movimiento lo controla el Tween, no el teclado
	pass

func _state_ride() -> void:
	# Durante el viaje la plataforma mueve al personaje, no el teclado
	pass
