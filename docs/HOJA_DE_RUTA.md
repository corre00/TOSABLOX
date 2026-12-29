# Hoja de ruta de TOSABOX

La hoja de ruta prioriza un prototipo pequeño y comprobable antes de añadir servicios complejos.

## Fase 0 — Fundamentos
- [x] Crear repositorio y documentación inicial.
- [x] Abrir rama de trabajo para arquitectura.
- [x] Proponer arquitectura técnica inicial.
- [ ] Revisar y aprobar las decisiones de tecnología.
- [ ] Definir política de contribuciones, licencias y seguridad.

## Fase 1 — Prototipo 3D local
- [ ] Incorporar proyecto Godot mínimo.
- [ ] Crear escena de prueba y personaje controlable.
- [ ] Añadir cámara, colisiones y controles.
- [ ] Crear un modo editor básico para colocar, mover y borrar objetos.
- [ ] Guardar y cargar una escena en un formato versionable.
- [ ] Automatizar validaciones del proyecto en GitHub Actions.

**Criterio de salida:** el proyecto se abre y ejecuta en Windows y Linux; las pruebas pasan en GitHub Actions.

## Fase 2 — TOSABOX Studio inicial
- [ ] Interfaz de edición en español.
- [ ] Jerarquía de objetos y panel de propiedades.
- [ ] Herramientas de transformación.
- [ ] Biblioteca de recursos originales.
- [ ] Guardado, carga y duplicación de proyectos.
- [ ] Validación de recursos antes de publicar.

## Fase 3 — Plataforma y cuentas
- [ ] Desplegar entorno de desarrollo del backend.
- [ ] Registro, inicio de sesión y recuperación segura.
- [ ] Perfiles y lista de amigos.
- [ ] Catálogo privado de pruebas.
- [ ] Almacenamiento y permisos por proyecto.

## Fase 4 — Multijugador
- [ ] Primera sala de prueba.
- [ ] Estado de partida validado por servidor.
- [ ] Sincronización de movimiento.
- [ ] Reconexión y control de desconexiones.
- [ ] Pruebas de carga y límites de salas.

## Fase 5 — Publicación y seguridad
- [ ] Flujo de revisión y publicación de mundos.
- [ ] Aislamiento de experiencias creadas por usuarios.
- [ ] Reportes, bloqueo y moderación.
- [ ] Herramientas de privacidad y protección de menores.
- [ ] Registro de auditoría y respuesta a incidentes.

## Fase 6 — Economía SABOX
- [ ] Modelo de datos y libro mayor inmutable.
- [ ] Operaciones transaccionales y antifraude.
- [ ] Historial visible para el usuario.
- [ ] Límites, reembolsos y soporte.
- [ ] Revisión legal antes de habilitar compras o monetización.

## Regla de trabajo

No marcar una tarea como terminada hasta que exista código, documentación o prueba verificable. No ejecutar compilaciones pesadas en equipos locales: las validaciones y compilaciones se harán en GitHub Actions cuando estén configuradas.
