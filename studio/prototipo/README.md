# TOSABOX Studio — Editor experimental

Editor 3D mínimo desarrollado como prototipo independiente con Godot 4.x.

## Abrir

1. Instalar Godot 4.x.
2. Importar el archivo `project.godot` de esta carpeta.
3. Ejecutar el proyecto.

## Controles

- **Clic derecho:** colocar un cubo en la escena.
- **Clic izquierdo:** seleccionar un cubo.
- **Q / E:** girar el objeto seleccionado.
- **Supr / Retroceso:** eliminar el objeto seleccionado.
- **Ctrl + S:** guardar el mundo en `user://tosabox_mundo.json`.
- **Ctrl + O:** cargar el mundo guardado.

## Límites actuales

- Solo permite crear cubos básicos.
- No tiene todavía herramientas de mover, escalar, terreno, materiales ni biblioteca de recursos.
- La cámara está fija.
- El guardado almacena transformaciones y nombres de los objetos; no guarda todavía materiales, jerarquías ni recursos externos.
- El formato JSON lleva versión inicial y aún no ofrece migraciones.

## Estado de validación

Los archivos están en el repositorio, pero este prototipo no se ha ejecutado en Godot. Es necesario comprobar carga de escena, análisis de scripts, selección por raycast y persistencia antes de considerarlo funcional.
