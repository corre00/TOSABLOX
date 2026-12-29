# Arquitectura técnica inicial de TOSABOX

**Estado:** propuesta técnica para prototipo. No representa todavía una implementación funcional.

## Decisión principal

Construir la primera versión sobre componentes abiertos, sustituibles y con licencias verificables.

| Área | Tecnología propuesta | Responsabilidad |
|---|---|---|
| Motor 3D y cliente | Godot 4.x | Renderizado, físicas, escenas y exportación multiplataforma |
| Lenguaje de juego | GDScript inicialmente | Lógica de experiencias y prototipos |
| Backend de juego | Nakama | Identidad, presencia, amigos, chat, almacenamiento y multijugador |
| Base de datos | PostgreSQL, gestionada por Nakama | Datos persistentes |
| Herramientas de backend | Go/TypeScript según módulo | Servicios propios e integraciones |
| Formatos de contenido | glTF/GLB y formatos nativos documentados | Intercambio de modelos y escenas |
| Automatización | GitHub Actions | Pruebas y compilaciones en servidores de GitHub |

## Motivos y límites

- Godot permite crear aplicaciones 2D/3D multiplataforma y usa licencia MIT. Al distribuir el motor debe conservarse el aviso de licencia y registrarse también las licencias de dependencias y recursos.
- Nakama ofrece servicios de juego social y multijugador. Su servidor y SDK oficiales se publican bajo Apache 2.0; hay que auditar dependencias y condiciones de cada versión.
- Nakama no sustituye al motor 3D ni al editor de mundos. Es una pieza de backend.
- El editor TOSABOX Studio será una aplicación propia construida sobre Godot; no se presupone que Godot Editor pueda convertirse directamente en el producto final.
- No se fijan versiones exactas hasta preparar el primer prototipo reproducible y comprobar compatibilidad.

## Arquitectura lógica

```text
TOSABOX
├── Cliente TOSABOX
│   ├── Inicio y cuenta
│   ├── Catálogo de experiencias
│   ├── Avatar e inventario
│   └── Ejecución de mundos (Godot)
├── TOSABOX Studio
│   ├── Editor de escenas
│   ├── Herramientas de terreno y objetos
│   ├── Scripts y pruebas
│   └── Publicación de experiencias
└── Servicios TOSABOX
    ├── API y autenticación
    ├── Nakama (social y multijugador)
    ├── PostgreSQL
    ├── Almacenamiento de recursos
    ├── Moderación y seguridad
    └── Economía SABOX
```

## Reglas críticas de diseño

1. El servidor valida toda operación sensible: saldo SABOX, compras, inventario, permisos y publicación.
2. El cliente nunca decide por sí solo el saldo, la propiedad de objetos ni los resultados competitivos.
3. Los mundos publicados se ejecutan aislados y con límites de CPU, memoria, red y acceso a archivos.
4. Los scripts de usuarios no tendrán acceso directo al sistema operativo, secretos ni servicios internos.
5. Cuentas, chat, contenido y pagos requieren controles de seguridad, privacidad, moderación y protección de menores antes de abrir el servicio.
6. SABOX será una unidad virtual interna sin promesa de conversión a dinero real. Cualquier monetización futura requiere análisis legal y de plataforma.
7. No se copiarán código, marcas, personajes, sonidos, mapas ni recursos propietarios de terceros.

## Primer prototipo verificable

El primer hito no será una plataforma masiva. Será una escena 3D local que permita:
- abrir TOSABOX;
- recorrer una escena sencilla con un personaje;
- colocar, mover y eliminar objetos básicos en modo editor;
- guardar y volver a cargar el proyecto;
- ejecutar pruebas automatizadas sin servidor externo.

Después se conectará el backend y se validará un prototipo multijugador pequeño.

## Referencias oficiales

- Godot: https://godotengine.org/license/
- Godot, documentación estable: https://docs.godotengine.org/en/stable/
- Nakama: https://github.com/heroiclabs/nakama
- Nakama, multijugador: https://heroiclabs.com/docs/nakama/concepts/multiplayer/
