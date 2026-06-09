# Prompt para generar el Diagrama de Componentes en otra IA

Copia y pega todo el texto dentro del siguiente bloque en ChatGPT, Claude, Gemini o cualquier otra IA para que te genere el diagrama de componentes exacto:

***

```text
Actúa como un arquitecto de software experto en diseño UML. Necesito que generes un Diagrama de Componentes UML detallado para mi aplicación de Flutter llamada "Velox" basada en la descripción técnica y la estructura de archivos que te proporcionará a continuación. 

Por favor, genera el diagrama utilizando código Mermaid (y describe brevemente la relación y puertos/interfaces entre componentes).

Aquí tienes toda la información del sistema:

1. TECNOLOGÍAS Y ESTRUCTURA GENERAL:
- Frontend: Flutter (Dart) con una arquitectura en capas desacopladas por estado.
- Gestión de Estado: Paquete Provider (ChangeNotifier).
- Base de datos local: Drift (SQLite) que compila de forma condicional para móvil (SQLite nativo) y web (IndexedDB).
- Arquitectura de carpetas en lib/:
  * lib/view/: Capa de UI y vistas reactivas.
  * lib/provider/: Capa de manejo de estado.
  * lib/controller/: Capa de lógica de negocio y cálculos.
  * lib/database/: Capa de datos con ORM Drift.

2. COMPONENTES DETALLADOS POR CAPA:

A. Capa de Presentación (lib/view/)
Contiene las pantallas que renderizan la UI y escuchan reactivamente al gestor de estado (Providers):
- UsuarioView: Gestión del perfil de usuario.
- ActividadView: Visualización y registro de actividades.
- SesionView: Planificación de entrenamientos.
- AnalisisView: Métricas y resúmenes de rendimiento.
- SincronizacionView: Estado de sincronización en la nube.
- TipoActividadView: Catálogo de deportes.
- AppNavigationDrawer (en lib/view/widgets/): Menú de navegación lateral común.

B. Capa de Gestión de Estado (lib/provider/)
Son clases que heredan de ChangeNotifier. Exponen variables del estado (como listas de datos o banderas de carga) a las vistas y disparan notificaciones:
- UsuarioProvider
- ActividadProvider
- SesionProvider
- AnalisisProvider
- SincronizacionProvider (simula y maneja la sincronización offline-first)
- TipoActividadProvider

C. Capa de Lógica de Negocio (lib/controller/)
Se encargan de validaciones y cálculos avanzados antes de interactuar con la base de datos:
- ActividadController: Calcula automáticamente velocidad promedio (m/s), ritmo promedio (seg/km) y estimación de calorías usando factores MET, peso corporal y duración.
- UsuarioController: Lógica de negocio del usuario.
- TipoActividadController: Lógica de catálogo de deportes.

D. Capa de Datos y Persistencia (lib/database/)
Es el componente central de persistencia y comunicación con la base de datos física:
- AppDatabase (Drift): Declara las tablas SQLite y expone los métodos CRUD (listar, insertar, eliminar, buscar).
- Las tablas declaradas en AppDatabase son:
  * Usuarios: Perfil, peso, altura, género.
  * TipoActividades: Deportes, factor calórico MET, colores e iconos.
  * Actividades: Distancia, duración, calorías, desnivel, nota, etc.
  * PuntoRutas: Coordenadas GPS (latitud, longitud, altitud) de cada ruta.
  * AnalisisRendimientos: Estadísticas acumuladas por período.
  * SesionEntrenamientos: Metas y entrenamientos planificados.
  * LogSincronizaciones: Bitácora de operaciones offline pendientes por sincronizar en la nube.
- Adaptadores de plataforma (database_io.dart, database_web.dart, database_stub.dart): Permiten la escritura física según la plataforma.

3. FLUJO DE DEPENDENCIAS Y RELACIONES:
- Las Vistas (.dart) consumen y escuchan cambios de los Providers.
- Los Providers delegan las operaciones pesadas y de validación a los Controllers.
- Los Controllers ejecutan consultas a través del componente central 'AppDatabase'.
- En casos de Logs o consultas directas de sincronización, los Providers interactúan directamente con 'AppDatabase'.
- 'AppDatabase' delega la conexión a los Adaptadores de Plataforma.
- Los Adaptadores leen/escriben físicamente en SQLite (en Apps nativas móviles o de escritorio) o IndexedDB (en Web).

Con base en esta información, por favor genera:
1. El código de un diagrama de componentes en Mermaid con estilo moderno (colores limpios y agrupado por subgrafos que representen las capas).
2. Una explicación de las interfaces y dependencias entre cada una de las capas.
```
***
