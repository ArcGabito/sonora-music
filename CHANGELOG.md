# SONORA MUSIC - CHANGELOG

---

## [Unreleased]

### Mejoras Estructurales (Architecture Documentation Update)

- **ARCHITECTURE.md**: Actualizada versión v1.0 con:
  - Documentación completa de características (Features)
  - Roadmap actualizado del plan de desarrollo
  - Definición de tecnologías y estructura de proyecto
  - Tabla de componentes tecnológicos (.NET 11, Blazor Hybrid, SQLite, etc.)

### Características Principales Implementadas

#### Archivos (Backend Logic)
- Importar archivos locales en Carpeta de Música ✓
- Escanear y sincronizar directorio con base de datos SQLite
- Leer Metadatos ID3 completos
- Obtener/Asignar portadas en alta calidad
- Gestión de Artistas, Álbumes y Géneros
- Búsqueda local optimizada

#### Reproductor Multimedia
- Controles completos (Reproducir, Pausar, Detener)
- Avanzar/Retroceder canciones
- Modo aleatorio (Shuffle) y bucle infinito
- Controles multimedia integrados

#### Sistema de Listas (Playlist)
- Creación de listas personalizadas
- Lista de Favoritos
- Reproducidos recientemente
- Más reproducidas
- Historial de reproducción completo

#### Descarga desde YouTube
- Gestión de términos y condiciones
- Ingreso múltiple de URLs de YouTube
- Soporte para múltiples carpetas de archivos
- Integración con servicios de cloud storage
- Métadatos completos (con fallback automático)
- Importación automática a biblioteca

#### Motor de Audio Avanzado
- Sistema de reproducción estable
- Control de volumen dinámico
- Reproducción en segundo plano (background mode)

#### Personalización del Usuario
- Cambios de portadas: Música, Álbumes, Listas
- Tema Claro/Oscuro switchable
- Personalización completa de colores
- Portada principal modificable

---

### Estado del Desarrollo - Fase 1: MVP

| Componente | Estado |
|------------|--------|
| WPF Application scaffold (.NET SDK) | ✅ Completado |
| Music model con metadatos básicos | ✅ Completado |
| Player básico (reproducir, pausar) | 🚧 En desarrollo |
| Library scan básico | 🚧 En desarrollo |
| Settings persistence | ⏳ Pendiente |

---

## [Unreleased] - Notas Técnicas Internas

### Archivos Core (`src/SonoraMusic.Core/`)
- Modelo `MusicEntry` con propiedades de metadatos ID3
- Services: `IMusicRepository`, `IAudioPlayerService`, `ISettingService`

### Infraestructura (`src/SonoraMusic.Infrastructure/`)
- Implementación SQLite con consultas optimizadas
- Drivers de audio y lectura de archivos
- Procesador de metadatos y portadas

### Presentación (`src/SonoraMusic.Presentation/`)
- Interfaz Blazor basada en MvvmCommunityToolkit
- Components: `PlayerControls`, `PlaylistView`, `LibraryView`
- Estilos tema claro/oscuro dinámicos

---

*Última actualización: 2025-12-18 - Documentación Arquitectura v1.0*
