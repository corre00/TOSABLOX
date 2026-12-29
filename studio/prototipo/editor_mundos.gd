extends Node3D
## Editor experimental de mundos TOSABOX.
## Atajos: clic izquierdo selecciona, clic derecho coloca cubo,
## flechas desplazan, RePág/AvPág suben o bajan, Q/E rota,
## + / - escala, Supr elimina, Ctrl+S guarda y Ctrl+O carga.

const ARCHIVO_MUNDO := "user://tosabox_mundo.json"
const DISTANCIA_RAYO := 500.0

@onready var camara: Camera3D = $Camara
@onready var estado: Label = $Interfaz/Panel/Estado

var objeto_seleccionado: MeshInstance3D
var contador_objetos: int = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_actualizar_estado("Editor listo. Clic derecho: añadir cubo.")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			_colocar_cubo(event.position)
		elif event.button_index == MOUSE_BUTTON_LEFT:
			_seleccionar(event.position)

	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_DELETE or event.keycode == KEY_BACKSPACE:
			_eliminar_seleccion()
		elif event.keycode == KEY_Q:
			_rotar_seleccion(-PI / 12.0)
		elif event.keycode == KEY_E:
			_rotar_seleccion(PI / 12.0)
		elif event.keycode == KEY_LEFT:
			_mover_seleccion(Vector3(-0.5, 0.0, 0.0))
		elif event.keycode == KEY_RIGHT:
			_mover_seleccion(Vector3(0.5, 0.0, 0.0))
		elif event.keycode == KEY_UP:
			_mover_seleccion(Vector3(0.0, 0.0, -0.5))
		elif event.keycode == KEY_DOWN:
			_mover_seleccion(Vector3(0.0, 0.0, 0.5))
		elif event.keycode == KEY_PAGEUP:
			_mover_seleccion(Vector3.UP * 0.5)
		elif event.keycode == KEY_PAGEDOWN:
			_mover_seleccion(Vector3.DOWN * 0.5)
		elif event.keycode == KEY_KP_ADD or event.keycode == KEY_EQUAL:
			_escalar_seleccion(1.1)
		elif event.keycode == KEY_KP_SUBTRACT or event.keycode == KEY_MINUS:
			_escalar_seleccion(0.9)
		elif event.keycode == KEY_S and event.ctrl_pressed:
			guardar_mundo()
		elif event.keycode == KEY_O and event.ctrl_pressed:
			cargar_mundo()

func _obtener_impacto(posicion: Vector2) -> Dictionary:
	var origen := camara.project_ray_origin(posicion)
	var final := origen + camara.project_ray_normal(posicion) * DISTANCIA_RAYO
	var consulta := PhysicsRayQueryParameters3D.create(origen, final)
	consulta.collide_with_areas = false
	return get_world_3d().direct_space_state.intersect_ray(consulta)

func _colocar_cubo(posicion: Vector2) -> void:
	var impacto := _obtener_impacto(posicion)
	var punto: Vector3
	if impacto.is_empty():
		var origen := camara.project_ray_origin(posicion)
		var direccion := camara.project_ray_normal(posicion)
		if absf(direccion.y) < 0.0001:
			_actualizar_estado("No se puede colocar aquí: el rayo es paralelo al suelo.")
			return
		var distancia := -origen.y / direccion.y
		if distancia < 0.0:
			_actualizar_estado("No se puede colocar detrás de la cámara.")
			return
		punto = origen + direccion * distancia + Vector3.UP * 0.5
	else:
		punto = impacto.position + Vector3.UP * 0.5

	var cubo := MeshInstance3D.new()
	cubo.name = "Objeto_%03d" % (contador_objetos + 1)
	var malla := BoxMesh.new()
	malla.size = Vector3.ONE
	cubo.mesh = malla
	cubo.position = punto
	var forma := StaticBody3D.new()
	forma.name = "Fisica"
	var colision := CollisionShape3D.new()
	var caja := BoxShape3D.new()
	caja.size = Vector3.ONE
	colision.shape = caja
	forma.add_child(colision)
	cubo.add_child(forma)
	$Objetos.add_child(cubo)
	contador_objetos += 1
	_seleccionar_nodo(cubo)

func _seleccionar(posicion: Vector2) -> void:
	var impacto := _obtener_impacto(posicion)
	if impacto.is_empty():
		_seleccionar_nodo(null)
		return
	var nodo: Node = impacto.collider
	while nodo != null and not (nodo is MeshInstance3D):
		nodo = nodo.get_parent()
	if nodo is MeshInstance3D and nodo.get_parent() == $Objetos:
		_seleccionar_nodo(nodo)
	else:
		_seleccionar_nodo(null)

func _seleccionar_nodo(nodo: MeshInstance3D) -> void:
	objeto_seleccionado = nodo
	if is_instance_valid(objeto_seleccionado):
		_actualizar_estado("Seleccionado: %s | Q/E rota | Supr elimina | Ctrl+S guarda" % objeto_seleccionado.name)
	else:
		_actualizar_estado("Sin selección | Clic derecho: añadir cubo | Ctrl+S: guardar")

func _mover_seleccion(desplazamiento: Vector3) -> void:
	if is_instance_valid(objeto_seleccionado):
		objeto_seleccionado.position += desplazamiento

func _escalar_seleccion(factor: float) -> void:
	if not is_instance_valid(objeto_seleccionado):
		return
	var nueva_escala := objeto_seleccionado.scale * factor
	nueva_escala = nueva_escala.clamp(Vector3.ONE * 0.1, Vector3.ONE * 10.0)
	objeto_seleccionado.scale = nueva_escala

func _eliminar_seleccion() -> void:
	if is_instance_valid(objeto_seleccionado):
		objeto_seleccionado.queue_free()
		_seleccionar_nodo(null)

func _rotar_seleccion(angulo: float) -> void:
	if is_instance_valid(objeto_seleccionado):
		objeto_seleccionado.rotate_y(angulo)

func guardar_mundo() -> void:
	var datos: Array[Dictionary] = []
	for objeto in $Objetos.get_children():
		if objeto is MeshInstance3D:
			datos.append({
				"nombre": objeto.name,
				"posicion": [objeto.position.x, objeto.position.y, objeto.position.z],
				"rotacion": [objeto.rotation.x, objeto.rotation.y, objeto.rotation.z],
				"escala": [objeto.scale.x, objeto.scale.y, objeto.scale.z]
			})
	var archivo := FileAccess.open(ARCHIVO_MUNDO, FileAccess.WRITE)
	if archivo == null:
		_actualizar_estado("Error al guardar: %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_string(JSON.stringify({"version": 1, "objetos": datos}, "\t"))
	archivo.close()
	_actualizar_estado("Mundo guardado. Objetos: %d" % datos.size())

func cargar_mundo() -> void:
	if not FileAccess.file_exists(ARCHIVO_MUNDO):
		_actualizar_estado("No existe todavía un mundo guardado.")
		return
	var archivo := FileAccess.open(ARCHIVO_MUNDO, FileAccess.READ)
	if archivo == null:
		_actualizar_estado("No se pudo abrir el archivo del mundo.")
		return
	var parseador := JSON.new()
	var resultado := parseador.parse(archivo.get_as_text())
	archivo.close()
	if resultado != OK or not (parseador.data is Dictionary):
		_actualizar_estado("El archivo del mundo no contiene datos válidos.")
		return
	var datos: Variant = parseador.data.get("objetos", [])
	if not (datos is Array):
		_actualizar_estado("Formato de mundo no válido.")
		return
	for hijo in $Objetos.get_children():
		hijo.queue_free()
	_seleccionar_nodo(null)
	contador_objetos = 0
	for entrada in datos:
		if not (entrada is Dictionary):
			continue
		var cubo := MeshInstance3D.new()
		cubo.name = str(entrada.get("nombre", "Objeto"))
		cubo.mesh = BoxMesh.new()
		var p: Array = entrada.get("posicion", [0.0, 0.5, 0.0])
		var r: Array = entrada.get("rotacion", [0.0, 0.0, 0.0])
		var s: Array = entrada.get("escala", [1.0, 1.0, 1.0])
		if p.size() == 3:
			cubo.position = Vector3(float(p[0]), float(p[1]), float(p[2]))
		if r.size() == 3:
			cubo.rotation = Vector3(float(r[0]), float(r[1]), float(r[2]))
		if s.size() == 3:
			cubo.scale = Vector3(float(s[0]), float(s[1]), float(s[2]))
		var cuerpo := StaticBody3D.new()
		var colision := CollisionShape3D.new()
		colision.shape = BoxShape3D.new()
		cuerpo.add_child(colision)
		cubo.add_child(cuerpo)
		$Objetos.add_child(cubo)
		contador_objetos += 1
	_actualizar_estado("Mundo cargado. Objetos: %d" % contador_objetos)

func _actualizar_estado(mensaje: String) -> void:
	if is_instance_valid(estado):
		estado.text = mensaje
