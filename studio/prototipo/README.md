# TOSABOX Studio — Editor experimental

Editor 3D mínimo desarrollado como prototipo independiente con Godot 4.x.

## Abrir

1. Instalar Godot 4.x.
2. Importar el archivo `project.godot` de esta carpeta.
3. Ejecutar el proyecto.

## Controles

- **Clic derecho:** colocar un cubo sobre el suelo o una superficie alcanzada por el rayo.
- **Clic izquierdo:** seleccionar un cubo.
- **Flechas:** desplazar el objeto seleccionado en el plano horizontal.
- **RePág / AvPág:** subir o bajar el objeto seleccionado.
- **Q / E:** girar el objeto seleccionado.
- **+ / -:** aumentar o reducir su escala.
- **Supr / Retroceso:** eliminar el objeto seleccionado.
- **Ctrl + S:** guardar el mundo en `user://tosabox_mundo.json`.
- **Ctrl + O:** cargar el mundo guardado.

## Límites actuales

- Solo permite crear cubos básicos.
- No incluye todavía terreno, materiales, biblioteca de recursos ni herramientas de cámara.
- La cámara está fija.
- El guardado almacena nombres y transformaciones de los objetos; no guarda materiales, jerarquías ni recursos externos.
- El formato JSON lleva versión inicial y aún no ofrece migraciones.

## Estado de validación

Los archivos están en el repositorio, pero este prototipo no se ha ejecutado en Godot. Es necesario comprobar carga de escena, análisis de scripts, selección por raycast y persistencia antes de considerarlo funcional.
