# TOSABOX

Plataforma independiente para crear, compartir y explorar mundos y experiencias interactivas en 3D.

## Identidad

- **Repositorio:** TOSABLOX
- **Nombre de la plataforma:** TOSABOX
- **Moneda virtual:** SABOX
- **Idioma principal:** español
- **Estado:** fase inicial de desarrollo

## Objetivo

Construir una plataforma propia que integre un motor 3D, **TOSABOX Studio**, experiencias multijugador, avatares, perfiles, catálogo de mundos y economía virtual SABOX.

## Documentación

- [Arquitectura técnica inicial](docs/ARQUITECTURA.md)
- [Hoja de ruta por fases](docs/HOJA_DE_RUTA.md)
- [Prototipo 3D de Godot](engine/prototipo/README.md)
- [TOSABOX Studio — editor experimental](studio/prototipo/README.md)

## Principios de desarrollo

- Código original y dependencias con licencias compatibles.
- Arquitectura modular y documentada.
- Seguridad, privacidad y protección de menores desde el diseño.
- Economía virtual transparente; SABOX no tendrá valor monetario real por defecto.
- Desarrollo incremental y pruebas antes de integrar componentes.
- Español como idioma principal de la documentación y la interfaz.

## Estructura prevista

```text
TOSABLOX/
├── docs/                 # Arquitectura y documentación
├── engine/               # Motor 3D y simulación
├── studio/               # Editor de creación
├── platform/             # Servicios de plataforma
├── clients/              # Aplicaciones cliente
├── services/             # Servicios de backend
├── assets/               # Recursos originales
├── tests/                # Pruebas automatizadas
└── README.md
```

Los directorios de implementación se incorporarán cuando existan componentes reales.

## Licencias y marcas

TOSABOX es un proyecto independiente y no está afiliado a Roblox Corporation. Las marcas, licencias y atribuciones de terceros se respetarán cuando se utilicen herramientas o dependencias externas.
