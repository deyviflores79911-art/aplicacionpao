# Diagrama de Componentes - Velox App

Este documento presenta la propuesta de **Diagrama de Componentes** para el proyecto de Flutter **Velox** (aplicación de registro y análisis de actividades físicas con sincronización offline-first).

Un diagrama de componentes de UML describe la organización y las dependencias de los módulos de software que componen una aplicación. En el caso de **Velox**, la arquitectura sigue un patrón de **Capas Acopladas por Estado Reactivo (MVVM/Controller con Provider)**.

---

## 1. El Diagrama de Componentes (Mermaid)

Puedes ver y renderizar este diagrama directamente en plataformas de Markdown compatibles (como GitHub, VS Code con extensión de Markdown) o copiar el código de abajo en [Mermaid Live Editor](https://mermaid.live/) para exportarlo en alta definición a **PNG, SVG o PDF**.

```mermaid
graph TB
    %% Definición de Estilos y Colores Premium
    classDef capaa fill:#0D0D11,stroke:#3E3F47,stroke-width:2px,color:#FFFFFF,rx:8px,ry:8px;
    classDef componente fill:#16161D,stroke:#8B5CF6,stroke-width:1.5px,color:#EAEAEA,rx:5px,ry:5px;
    classDef persistencia fill:#111A24,stroke:#3B82F6,stroke-width:1.5px,color:#EAEAEA,rx:5px,ry:5px;
    classDef motor fill:#1C131A,stroke:#EC4899,stroke-width:1.5px,color:#EAEAEA,rx:5px,ry:5px;

    %% Subgrafos (Capas del Sistema)
    subgraph CapaPresentacion ["Capa de Presentación (Vistas / UI)"]
        V1["UsuarioView"]
        V2["ActividadView"]
        V3["SesionView"]
        V4["AnalisisView"]
        V5["SincronizacionView"]
        V6["TipoActividadView"]
        W1["AppNavigationDrawer (Widget)"]
    end

    subgraph CapaEstado ["Capa de Gestión de Estado (Providers)"]
        P1["UsuarioProvider"]
        P2["ActividadProvider"]
        P3["SesionProvider"]
        P4["AnalisisProvider"]
        P5["SincronizacionProvider"]
        P6["TipoActividadProvider"]
    end

    subgraph CapaNegocio ["Capa de Lógica de Negocio (Controllers)"]
        C1["UsuarioController"]
        C2["ActividadController"]
        C3["TipoActividadController"]
    end

    subgraph CapaDatos ["Capa de Persistencia (Modelos / Base de Datos)"]
        DB["AppDatabase (Drift)"]
        DA["Adaptadores de Plataforma (database_io, database_web, database_stub)"]
    end

    subgraph Almacenamiento ["Almacenamiento Físico"]
        SQLite[("SQLite (.db) - Nativo")]
        IndexedDB[("IndexedDB - Web")]
    end

    %% Relaciones y Flujo de Dependencias (Interfaces de Uso)
    CapaPresentacion -.->|1. Escucha cambios y dibuja| CapaEstado
    CapaPresentacion -.->|2. Dispara eventos| CapaEstado
    
    CapaEstado -->|3. Delega lógica de negocio| CapaNegocio
    CapaEstado -->|3b. Acceso directo (Logs/Sync)| DB

    CapaNegocio -->|4. Ejecuta transacciones y consultas| DB

    DB -->|5. Utiliza compilación condicional| DA
    DA -->|6. Escribe/Lee físicamente| SQLite
    DA -->|6. Escribe/Lee físicamente| IndexedDB

    %% Asignación de Estilos
    class CapaPresentacion,CapaEstado,CapaNegocio,CapaDatos,Almacenamiento capaa;
    class V1,V2,V3,V4,V5,V6,W1 componente;
    class P1,P2,P3,P4,P5,P6 componente;
    class C1,C2,C3 componente;
    class DB,DA persistencia;
    class SQLite,IndexedDB motor;
```

---

## 2. Descripción de las Capas y Componentes

### A. Capa de Presentación (Views & Widgets)
Esta capa contiene la interfaz gráfica del usuario de Flutter. Las vistas son reactivas, lo que significa que no gestionan la base de datos de manera directa; en su lugar, delegan al `Provider` correspondiente.
*   **Vistas Principales (`UsuarioView`, `ActividadView`, etc.)**: Representan las pantallas individuales de la app (gestión de usuarios, registro de actividades deportivas, planificación de sesiones, visualización de métricas de rendimiento y estado de la sincronización).
*   **`AppNavigationDrawer`**: Menú lateral reutilizable para navegar fluidamente entre todas las vistas de la aplicación.

### B. Capa de Gestión de Estado (`Provider`)
Funciona como el intermediario (o *ViewModel*) entre la UI y la lógica del negocio. Hereda de `ChangeNotifier` y expone las variables reactivas (ej. `actividades`, `logsPendientes`, `cargando`) que la UI renderiza.
*   Al realizar una acción (como insertar un usuario), la vista invoca una función en el `Provider`.
*   Este invoca la lógica de validación/cálculo, solicita el almacenamiento y finalmente notifica a las vistas usando `notifyListeners()`.

### C. Capa de Lógica de Negocio (`Controller`)
Esta capa es responsable de los cálculos y las transformaciones de datos del negocio.
*   **`ActividadController`**: Realiza cálculos avanzados antes de enviar los datos a guardar (cálculo automático de la velocidad promedio en m/s, ritmo en min/km, y cálculo de calorías estimadas con base en el coeficiente **MET**, peso del usuario y duración).
*   **`UsuarioController`** y **`TipoActividadController`**: Manejan la lógica de inicialización y actualización de catálogos.

### D. Capa de Persistencia y Datos (`Drift Database`)
Se encarga de la comunicación directa con el almacenamiento estructurado usando **Drift** (ORM reactivo para Flutter/Dart).
*   **`AppDatabase`**: Centraliza todas las tablas definidas (`Usuarios`, `Actividades`, `PuntoRutas`, `AnalisisRendimientos`, `SesionEntrenamientos`, `LogSincronizaciones`) y expone funciones asíncronas de base de datos (`insertarUsuario`, `listarLogsPendientes`, etc.).
*   **Adaptadores (`database_io`, `database_web`)**: Permiten a la aplicación ejecutarse de forma multiplataforma (escribiendo en archivos SQLite reales en móviles/computadoras de escritorio o usando IndexedDB en la web).

---

## 3. ¿Cómo exportar o presentar este diagrama?

Tienes tres opciones fáciles para presentar este diagrama en tus entregas académicas o laborales:

1.  **Copiar y pegar en un visualizador en línea**:
    *   Copia el bloque de código de arriba (de la línea ````graph TB```` a ````class SQLite,IndexedDB motor;````).
    *   Pégalo en el editor de **[Mermaid Live Editor](https://mermaid.live/)**.
    *   Podrás descargarlo directamente como **PNG**, **SVG** o un **PDF** de alta resolución.
2.  **Usar Draw.io o Lucidchart**:
    *   En Draw.io, ve a `Arrange -> Insert -> Advanced -> Mermaid...`
    *   Pega el código y te generará figuras editables automáticamente para que puedas moverlas de posición o cambiar los colores a tu gusto.
3.  **Generador nativo en Markdown**:
    *   Si utilizas Visual Studio Code, presiona `Ctrl + Shift + V` sobre este archivo para ver la vista previa interactiva con el diagrama ya renderizado.
