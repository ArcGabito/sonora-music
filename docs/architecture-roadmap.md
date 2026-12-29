
*Version: 1.0*
**Ultima actualización: 2026.12**

# SONORA MUSIC - ARCHITECTURE ROADMAP

---

## VISIÓN GENERAL

Sonora Music es una aplicación desktop completa para la gestión y reproducción de música, desarrollada con un enfoque moderno y escalable.

### Objetivos Principales:
- Proporcionar una experiencia musical intuitiva y flexible
- Soporte multiplataforma con interfaz gráfica moderna
- Gestión integral de librerías musicales locales y streaming

---

## ARQUITECTURA TÉCNICA

### Stack Tecnológico:

| Componente | Tecnología | Propósito |
|------------|------------|----------|
| Framework | .NET 8.0 / WPF | Desarrollo principal |
| UI Framework | WPF (Windows Presentation Foundation) | Interfaz gráfica |
| Base de Datos | SQLite | Almacenamiento local |
| Serialization | Newtonsoft.Json | Persistencia JSON |
| Audio Engine | NativeAudio.dll | Reproducción multimedia |
| Metadatos | MetaBrain | Lectura ID3 tags |
| API Client | RestSharp / HttpClient | Web APIs |




`
┌─────────────────────────────────────────────────────────────┐
│                    LAYER 1: PRESENTATION                     │
│                   (Interfaz de Usuario)                      │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│      ┌──────────┐      ┌──────────┐      ┌──────────┐    │
│      │  Player  │      │  Library │      │  Playlist│    │
│      │   UI     │      │   UI     │      │   UI     │    │
│      └─────┬────┘      └─────┬────┘      └─────┬────┘    │
│            │                   │                  │          │
└────────────┼───────────────────┼─────────────────┼──────────┘
             │                   │                 │
`



---

## DETALLE POR LÁMINA DE APLICACIÓN

### WPF APPLICATION STRUCTURE

`
SonoraMusic.Core/
├── Models/
│   ├── Music.cs              // Song model with metadata
│   ├── Artist.cs             // Artist information
│   ├── Album.cs              // Album data
│   ├── Playlist.cs           // Playlist structure
│   └── Settings.cs           // Application settings
│
├── Services/
│   ├── IPlayerService.cs     // Player interface
│   ├── ILibraryService.cs    // Library operations interface
│   ├── IPlaylistService.cs   // Playlist management interface
│   └── IMetadataService.cs   // Metadata handling interface
│
├── Repository/
│   ├── MusicRepository.cs    // SQLite wrapper
│   ├── SettingsRepository.cs // Config storage
│   └── BaseRepository.cs     // Common repository pattern
│
└── Exceptions/
    ├── MusicNotFoundException.cs
    └── DatabaseException.cs

SonoraMusic.Domain/
├── Player/PlayerState.cs     // Playback states enum
└── Library/MusicLibrary.cs   // Library manager

SonoraMusic.UI (
├── App.xaml                 // WPF Application main
├── MainWindow.xaml          // Main window
│
├── Views/
│   ├── PlayerView.xaml      // Music player view
│   └── LibraryView.xaml     // Music browser view
│
├── Models/ViewModels/
│   ├── PlayerViewModel.cs
│   ├── LibraryViewModel.cs
│   └── SettingsViewModel.cs
│
└── Commands/Commands/
    ├── PlayCommand.cs
    ├── PauseCommand.cs
    ├── NextCommand.cs
    └── ScanCommand.cs

SonoraMusic.Infra (
├── Extensions/               // Custom extensions
├── Helpers/
│   ├── MetadataHelper.cs     // ID3 tag handling
│   └── PathHelper.cs         // File path operations
│
└── ExternalLibs/             // Third-party libraries wrapper
    ├── NativeAudio.dll       // Audio playback engine
    └── MetaBrain.dll        // Metadata reader

SonoraMusic.Core.Infrastructure/
├── DataProviders/
│   ├── MusicDataProvider.cs  // Database queries
│   └── SettingsDataProvider.cs
│
└── ConfigManager/            // Configuration loading
    ├── ConfigFileReader.cs
    └── SettingsLoader.cs


---

## REPOSITORIO ESTRUCTURA COMPLETA

`
.
├── core/SonoraMusic/
│   ├── Models/           // Data models
│   ├── Services/         // Business logic
│   ├── Repository/       // DB access layer
│   └── Exceptions/       // Custom exceptions
│
├── core/SonoraMusic.Domain/
│   ├── Player/          // Player domain classes
│   └── Library/         // Library domain
│
├── core/SonoraMusic.UI/
│   ├── App.xaml         // WPF Application entry
│   ├── MainWindow.xaml   // Main UI
│   ├── Views/           // View definitions
│   ├── Models/ViewModels/  // MVVM ViewModels
│   └── Commands/Commands/  // MVVM Commands
│
├── core/SonoraMusic.Infra/
│   ├── Extensions/      // Custom extensions
│   ├── Helpers/         // Utility helpers
│   └── ExternalLibs/    // Third-party wrappers
│
├── core/SonoraMusic.Core.Infrastructure/
│   └── DataProviders/   // Database access
│
└── .NET Core SDK 8.0 project files
`

---

## ARQUITECTURA DE REPRODUCCIÓN (Player Flow)

`
User Input → Commands/Commands/PlayCommand.cs
              ↓
    Services/IPlayerService.cs
              ↓
     Repository/MusicRepository.cs 
              ↓
         SQLite Database
              ↓
  ExternalLibs/NativeAudio.dll
              ↓
        User hears audio
`

---

## PLAN DE DESARROLLO (ROADMAP)

### Fase 1: MVP (Minimally Viable Product) - Prioridad Alta
- [x] WPF Application scaffold (.NET SDK)
- [x] Music model con metadatos básicos
- [ ] Player básico (reproducir, pausar)
- [ ] Library scan básico
- [ ] Settings persistence


