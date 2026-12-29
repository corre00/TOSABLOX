extends CharacterBody3D
## Controlador de movimiento del prototipo TOSABOX.
## Controles: WASD o flechas, Espacio para saltar, ratón para mirar, Esc para liberar el ratón.

@export var velocidad_movimiento: float = 6.0
@export var fuerza_salto: float = 4.5
@export var sensibilidad_raton: float = 0.0025

@onready var pivote_cámara: Node3D = $PivoteCamara

var gravedad: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * sensibilidad_ratón)
		pivote_cámara.rotate_x(-event.relative.y * sensibilidad_ratón)
		pivote_cámara.rotation.x = clampf(pivote_cámara.rotation.x, deg_to_rad(-80.0), deg_to_rad(80.0))
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravedad * delta

	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = fuerza_salto

	var horizontal := float(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - float(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT))
	var vertical := float(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - float(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	var entrada := Vector2(horizontal, vertical).limit_length(1.0)
	var direccion := (global_transform.basis * Vector3(entrada.x, 0.0, entrada.y)).normalized()

	if direccion.length_squared() > 0.0:
		velocity.x = direccion.x * velocidad_movimiento
		velocity.z = direccion.z * velocidad_movimiento
	else:
		velocity.x = move_toward(velocity.x, 0.0, velocidad_movimiento)
		velocity.z = move_toward(velocity.z, 0.0, velocidad_movimiento)

	move_and_slide()
