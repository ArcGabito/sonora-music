# SONORA MUSIC - ARCHITECTURE v1.0

---

## VISIÓN GENERAL

**Sonora Music** es una aplicación **Cross-Platform Hybrid** completa para la gestión y reproducción de música, desarrollada con un enfoque moderno y escalable mediante **Blazor Hybrid + .NET 11**.

La aplicación combina:
- Reproductor de música local avanzada
- Descargador MP3 desde URLs de YouTube
- Gestión integral de librerías musicales y streaming
- Interfaz web moderna embebida en el dispositivo

### Objetivos Principales:

#### 1. Archivos (Logica Backend)
- Importar archivos locales en Carpeta de Música
- Escanear y sincronizar el directorio de Música con la base de datos SQLite
- Leer Metadatos ID3.
- Poder obtener/asignar portadas en buena calidad
- Obtener artistas, álbumes y géneros
- Búsqueda local

#### 2. Reproductor
- Reproducir, pausar y detener
- Siguiente y anterior
- Reproducción aleatoria y bucle
- Controles multimedia

#### 3. Playlist
- Poder crear listas personalizadas
- Favoritos
- Reproducidos recientemente
- Mas reproducidas
- Historial de reproducción

#### 4. Descargar
- Aceptar términos y condiciones
- Ingresar URL de Youtube
- Poder agregar mas de una carpeta de archivos
- Poder agregar un servicio de cloud storage
- Consultar metadatos disponibles o obtenerlos si es necesario
- Incorporar automáticamente a la biblioteca

#### 5. Motor de Audio
- Gestión de reproducción
- Volumen
- Reproducción en segundo plano

#### 6. Personalización
- Poder cambiar portadas de música, álbumes, listas
- Tema claro/oscuro
- Poder modificar los colores/tema de la aplicación
- Poder cambiar la portada principal

---

## PLAN DE DESARROLLO (ROADMAP)

### Fase 1: MVP (Minimally Viable Product) - Prioridad Alta
- [x] WPF Application scaffold (.NET SDK)
- [x] Music model con metadatos básicos
- [ ] Player básico (reproducir, pausar)
- [ ] Library scan básico
- [ ] Settings persistence

---

## PLAN DE DESARROLLO FASES FUTURAS

### Fase 2: Mejoras de Rendimiento y UX
- Optimización de escaneo de biblioteca
- Cache local para metadatos
- Notificaciones en tiempo real
- Mejor diseño UI/UX

### Fase 3: Funcionalidades Avanzadas
- Sync con Spotify, Apple Music
- Creación de playlists colaborativas
- Modo offline completo
- Análisis de música y estadísticas

---

## TECNOLOGÍAS UTILIZADAS

| Componente | Tecnología | Versión |
|------------|------------|---------|
| Framework | Blazor Hybrid | .NET 11 |
| UI Framework | MvvmCommunityToolkit | Latest |
| Datos | SQLite | NET Standard |
| Audio Engine | MediaElementControl | Latest |
| Metadatos | NAudio | Latest |

---

## ESTRUCTURA DE PROYECTO

```
SonoraMusic/
├── src/SonoraMusic.Core/          # Núcleo, modelos y servicios básicos
├── src/SonoraMusic.Infrastructure/ # Implementaciones de repositorios e I/O
├── src/SonoraMusic.Presentation/  # Interfaz de usuario Blazor
└── docs/                          # Documentación técnica
    ├── ARCHITECTURE.md            # Arquitectura actual
    └── README.md                  # Guías de uso interno
```

---

## CONVECCIONES DE DESARROLLO

- Commits con formato **Conventional Commits** (ej: `feat`, `fix`, `docs`)
- Actualizar CHANGELOG.md en cada modificación
- Uso de .NET 11 SDK para desarrollo y producción
- Código organizado por capas (Core, Infrastructure, Presentation)

---

*Última actualización: $(date)*
