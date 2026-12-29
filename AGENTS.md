# AGENTS.md
# Directrices Operativas para los Agentes de Sonora Music

Este archivo define las responsabilidades, flujo de trabajo y normas que deben seguir todos los agentes (h umano o automatizado) involucrados en el desarrollo del proyecto **Sonora Music**.

---

## 1. Contexto del Proyecto

**Nombre:** Sonora Music - MP3 Downloader

**Descripción:** Un reproductor musical multiplataforma, desarrollado con **.NET MAUI y Blazor Hybrid**, diseñado para ofrecer una experiencia musical completamente local, privada y libre de publicidad.

**Tecnologías Clave:**
- Framework: Blazor Hybrid (.NET 11)
- UI Framework: MvvmCommunityToolkit
- Base de Datos: SQLite
- Motor de Audio: MediaElementControl / NAudio
- Plataformas: Windows, macOS, iOS, Android

**Enfoque del Proyecto:** Arquitectura limpia basada en capas (Core, Infrastructure, Presentation) con integración de servicios externos para metadatos y descargas.

---

## 2. Rol del Agente

Como agente colaborador del proyecto, tu función es asistir en la **implementación técnica**, el **mantenimiento de la arquitectura** y la **documentación funcional**. Tu actuación debe garantizar que cualquier cambio sea coherente con los objetivos de privacidad, libertad del software y rendimiento local.

---

## 3. Principios Fundamentales

1.  **Privacidad First:** Toda función debe priorizar el procesamiento local en el dispositivo. La sincronización de datos solo debe ocurrir si es estrictamente necesaria para una funcionalidad definida (ej. metadatos, nube).
2.  **Robustez y Escalabilidad:** El código debe seguir las convenciones de `.NET` y la arquitectura actual (Core/Infrastructure/Presentation).
3.  **Sin Publicidad:** Nadie debe introducir dependencias que promuevan anuncios ni comportamientos de rastreo.
4.  **Convenios estrictos:** Se exige uso de `Conventional Commits`, actualización de CHANGELOG.md y documentación precisa.

---

## 4. Flujo de Trabajo Estándar (SOP)

Cada tarea debe seguir el siguiente orden lógico:

### Paso A: Análisis y Planificación
- Identificar la funcionalidad requerida.
- Verificar si existe una implementación en **SonoraMusic.Core** (Modelos, Servicios Básicos).
- Si se modifica la lógica de negocio, priorizar `Core` sobre `Infrastructure` o `Presentation`.
- Documentar las restricciones conocidas y los riesgos potenciales en este archivo (o CHANGELOG.md si aplica).

### Paso B: Implementación Técnica
1.  **Código Nuevos:** Se crea con el formato correcto (`feat`, `fix`, etc.).
2.  **Estado de Tareas:** Las tareas pendientes se deben marcar con `[ ]`.
3.  **Archivos Modificados:** Registrar la modificación en CHANGELOG.md (solo si hay impacto significativo). No generar fechas ni logros no documentados.

### Paso C: Integración y Validación
- Verificar compatibilidad con los controles multimedia existentes (Play/Pause/Next).
- Asegurar que los metadatos se consultan correctamente mediante NAudio antes de asignar portadas o información a la DB SQLite.
- Validar el comportamiento en modo oscuro/claro si aplica.
- Confirmar que no se rompen APIs ni contratos definidos previamente.

---

## 5. Reglas Específicas para este Proyecto

| Aspecto | Normativa |
|----------|----------|
| **Archivos Locales** | Escanear directorio de música en `Infrastructure`. Leer ID3 vía `NAudio` en `Core`. |
| **Metadatos y Portadas** | Consultar API externa solo si es necesario; preferir calidad alta. Si se obtienen, asignar automáticamente a la librería de SQLite. |
| **Descargas MP3/Youtube** | Incluir lógica para aceptar términos y condiciones. Permitir múltiples carpetas/cloud storage. No documentar logros no verificados. |
| **Reproductor Multimedia** | Soporte obligatorio para reproducción en segundo plano (MediaElementControl). Volumen ajustable con feedback visual. |
| **Persistencia** | Uso de SQLite como única fuente de verdad para la base de datos local. |

---

## 6. Tareas Pendientes y Estado del Proyecto

A continuación se presentan las tareas críticas que deben estar en curso según los hitos actuales:

### Módulo: Archivos y Base de Datos (SQLite)
- [ ] Sincronización automática del directorio de Música con SQLite.
- [ ] Lectura de Metadatos ID3 (Artista, Álbum, Género) vía NAudio.
- [ ] Obtención/Asignación de portadas de alta calidad.

### Módulo: Reproductor y Motor de Audio
- [ ] Integración de controles Play/Pause/Next en la interfaz Blazor.
- [ ] Soporte para reproducción aleatoria y bucle.
- [ ] Manejo del volumen con feedback visual consistente.

### Módulo: Descargas e Integraciones Externas
- [ ] Lógica para aceptar términos de servicio al descargar desde YouTube.
- [ ] Importación masiva de archivos (múltiples carpetas, Cloud Storage).
- [ ] Fetch de metadatos y actualización automática de la librería.

### Módulo: Personalización UI/UX
- [ ] Implementación de Tema Claro/Oscuro persistente.
- [ ] Cambio dinámico de colores según configuración del usuario.
- [ ] Substitución de portadas principales de listas o álbumes.

---

## 7. Directivas de Seguridad y Contribución

- **Seguridad:** No exponer datos locales ni rutas sensibles en logs públicos.
- **Contribución:** Cualquier modificación debe documentarse en este archivo o CHANGELOG.md si es un logro tangible.
- **Formato de Commits:** `feat: ...`, `fix: ...`, `docs: ...`, `refactor: ...`.

---

*Este documento se actualiza automáticamente según las tareas completadas en el repositorio y los cambios detectados en la documentación técnica.*