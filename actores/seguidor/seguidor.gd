extends CharacterBody2D

# Velocidad de movimiento en píxeles por segundo
const SPEED: float = 160.0

# Distancia aproximada en píxeles que el seguidor mantiene del objetivo
const STOP_DISTANCE: float = 80.0

# Distancia en píxeles entre los puntos guardados del rastro
const TRAIL_STEP: float = 8.0

# Distancia a la que se considera alcanzado un punto del rastro
const REACH_DISTANCE: float = 8.0

# Duración del salto en segundos
const JUMP_DURATION: float = 0.4

# Altura visual del salto en píxeles
const JUMP_HEIGHT: float = 16.0

# Nodo que el seguidor debe perseguir (se asigna desde el Inspector)
@export var target: Node2D

# Puntos por donde ha pasado el objetivo. Cada punto es un diccionario con "position".
# Si en ese punto el objetivo saltó, también tiene "landing" (punto de aterrizaje)
# y "elevation" (altura de aterrizaje).
var trail: Array[Dictionary] = []

# Indica si el objetivo está saltando (mientras salta no se guardan puntos)
var target_is_jumping: bool = false

# Indica si el seguidor está saltando
var is_jumping: bool = false

# Indica si el seguidor viaja en una plataforma
var is_riding: bool = false

# Nivel de altura actual: 0 = en el suelo, 1 = encima de una plataforma
var elevation: int = 0

# Tweens del salto en curso (se guardan para poder cancelarlos al cargar una partida)
var move_tween: Tween
var arc_tween: Tween

# Posición vertical normal del sprite (sin el arco del salto)
var visual_base_y: float = 0.0

# Sprite del seguidor (se usa para dibujar el arco del salto)
@onready var visual: Sprite2D = $MarcadorVisual

func _ready() -> void:
	# Guarda la posición vertical normal del sprite
	visual_base_y = visual.position.y

	# Ajusta las colisiones según la altura inicial
	_update_collision_mask()

	# No hace nada más si no hay objetivo asignado
	if target == null:
		return

	# Guarda la posición inicial del objetivo como primer punto del rastro
	trail.append({"position": target.global_position})

	# Escucha los saltos del objetivo
	target.jump_started.connect(_on_target_jump_started)
	target.jump_finished.connect(_on_target_jump_finished)

func _physics_process(_delta: float) -> void:
	# No hace nada si no hay objetivo asignado
	if target == null:
		return

	# No se mueve mientras viaja en una plataforma
	if is_riding:
		return

	# Guarda un punto nuevo cuando el objetivo se aleja del último punto (salvo durante su salto)
	if not target_is_jumping and target.global_position.distance_to(trail.back()["position"]) >= TRAIL_STEP:
		trail.append({"position": target.global_position})

	# No se mueve mientras salta
	if is_jumping:
		return

	# Cantidad de puntos que el seguidor debe dejar entre él y el objetivo
	var delay_points: int = int(STOP_DISTANCE / TRAIL_STEP)

	# Descarta los puntos más antiguos que ya alcanzó
	while trail.size() > delay_points and global_position.distance_to(trail[0]["position"]) < REACH_DISTANCE:
		var reached_point: Dictionary = trail.pop_front()
		# Si en ese punto el objetivo saltó, el seguidor salta igual
		if reached_point.has("landing"):
			start_jump(reached_point["landing"], reached_point["elevation"])
			return

	# Se detiene si el objetivo está cerca
	if trail.size() <= delay_points:
		velocity = Vector2.ZERO
		return

	# Se mueve hacia el punto más antiguo del rastro
	var direction: Vector2 = global_position.direction_to(trail[0]["position"])
	velocity = direction * SPEED
	move_and_slide()

func start_jump(landing_position: Vector2, landing_elevation: int) -> void:
	is_jumping = true
	velocity = Vector2.ZERO

	# Mueve al seguidor hasta el punto de aterrizaje
	move_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	move_tween.tween_property(self, "global_position", landing_position, JUMP_DURATION)
	move_tween.finished.connect(_on_jump_finished.bind(landing_elevation))

	# Sube y baja el sprite para dibujar el arco del salto
	arc_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	arc_tween.tween_property(visual, "position:y", -JUMP_HEIGHT, JUMP_DURATION / 2.0).as_relative().set_ease(Tween.EASE_OUT)
	arc_tween.tween_property(visual, "position:y", JUMP_HEIGHT, JUMP_DURATION / 2.0).as_relative().set_ease(Tween.EASE_IN)

func set_riding(value: bool) -> void:
	# Activa o desactiva el viaje en plataforma: durante el viaje el seguidor no se mueve
	is_riding = value
	velocity = Vector2.ZERO

	# Al terminar el viaje reinicia el rastro desde la posición actual del objetivo
	if not value and target != null:
		trail.clear()
		trail.append({"position": target.global_position})
		target_is_jumping = false

func set_elevation(value: int) -> void:
	# Cambia la altura y actualiza las colisiones según la nueva altura
	elevation = value
	_update_collision_mask()

func get_save_data() -> Dictionary:
	# Devuelve los datos del Seguidor que se guardan: posición y altura
	return {
		"position": global_position,
		"elevation": elevation,
	}

func apply_save_data(data: Dictionary) -> void:
	# Cancela cualquier salto en curso y devuelve el sprite a su posición normal
	if move_tween != null and move_tween.is_valid():
		move_tween.kill()
	if arc_tween != null and arc_tween.is_valid():
		arc_tween.kill()
	visual.position.y = visual_base_y

	# Coloca al seguidor en la posición y la altura guardadas
	global_position = data.get("position", global_position)
	set_elevation(data.get("elevation", 0))

	# Reinicia sus estados y su velocidad
	velocity = Vector2.ZERO
	is_jumping = false
	is_riding = false
	target_is_jumping = false

	# Reinicia el rastro desde la posición actual del objetivo
	trail.clear()
	if target != null:
		trail.append({"position": target.global_position})

func _on_jump_finished(landing_elevation: int) -> void:
	# Al aterrizar actualiza la altura y vuelve a seguir el rastro
	set_elevation(landing_elevation)
	is_jumping = false

func _update_collision_mask() -> void:
	# Capa 5: plataformas (bloquean en el suelo). Capa 6: bordes (bloquean encima de una plataforma)
	set_collision_mask_value(5, elevation == 0)
	set_collision_mask_value(6, elevation == 1)

func _on_target_jump_started(from_position: Vector2, landing_position: Vector2, landing_elevation: int) -> void:
	# Guarda el punto donde el objetivo empezó a saltar, su aterrizaje y la altura de aterrizaje
	trail.append({"position": from_position, "landing": landing_position, "elevation": landing_elevation})
	target_is_jumping = true

func _on_target_jump_finished() -> void:
	# El objetivo aterrizó: se vuelven a guardar puntos del rastro
	target_is_jumping = false
