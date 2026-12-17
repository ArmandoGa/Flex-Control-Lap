# Flex Control Lap — Sistema Web de Gestión y Préstamo de Equipos

Sistema web intranet desarrollado para **Flextronics Manufacturing Aguascalientes S.A. de C.V.** (proyecto de Residencias Profesionales de Ingeniería en Sistemas Computacionales, 2010), diseñado para administrar el inventario de equipos portátiles (laptops), usuarios y el flujo de solicitudes y préstamos internos.

> **Nota histórica y de arquitectura:** Este proyecto fue construido bajo los estándares tecnológicos corporativos vigentes en 2010 en la planta (ecosistema Microsoft: ASP clásico, IIS 7, ODBC y Microsoft Access 2007), demostrando el diseño completo de un sistema empresarial desde la lógica de negocio y base de datos hasta la documentación de despliegue en servidor.

---

## Funcionalidades principales

* **Control de Acceso y Seguridad:** Autenticación de usuarios mediante validación de credenciales (`index.asp`, `acceso.asp`, `Seguridad.asp`) y gestión de sesiones.
* **Gestión de Inventario de Equipos (CRUD):** Registro, consulta, visualización y eliminación de equipos disponibles (`Equipos.asp`, `ProcesarEquipos.asp`, `MostrarEquipos.asp`, `BorrarEquipos.asp`).
* **Flujo de Solicitudes y Préstamos:**
  * Módulo para solicitar equipos en préstamo (`SolicitarPrestamos.asp`, `SolicitarEquipos.asp`).
  * Panel administrativo para aprobar o denegar solicitudes (`AprovarPrestamos.asp`, `AprovarEquipos.asp`, `DenegarEquipos.asp`).
  * Consulta de historial y control de préstamos activos (`MostrarPrestamos.asp`, `BorrarPrestamos.asp`).
* **Administración de Usuarios:** Alta, consulta y baja de usuarios del sistema (`Usuarios.asp`, `ProcesarUsuarios.asp`, `MostrarUsuarios.asp`, `BorrarUsuarios.asp`).

---

## Arquitectura y Tecnologías

* **Backend / Lógica de Servidor:** Active Server Pages (**ASP Clásico** / VBScript).
* **Frontend:** HTML, CSS (`EstiloFecha.css`) e interfaz interactiva con componentes Adobe Flash (`.swf`) para navegación y menús.
* **Base de Datos:** **Microsoft Access 2007** (`Flex Control Lap.accdb` y `Acceso.accdb`).
* **Servidor Web y Conectividad:** **Internet Information Services (IIS 7)** y **Orígenes de Datos ODBC** (`Microsoft Access Driver`).

---

## Estructura del Repositorio

```text
├── Flex Control Lap/      # Código fuente web (.asp, hojas de estilo .css, recursos gráficos y menús .swf)
├── BD/                    # Archivos de estructura de base de datos Microsoft Access (.accdb)
└── docs/                  # Manual de Configuración técnica para despliegue en IIS y ODBC
```

---

## Requisitos y Despliegue (Entorno Windows / IIS)

Para ejecutar este sistema en un entorno local Windows, se requiere habilitar el servidor web de Microsoft y configurar el puente de base de datos (detallado paso a paso con capturas en el **Manual de Configuración** incluido en el repositorio):

1. **Habilitar IIS:** Activar *Internet Information Services* desde *Características de Windows* y copiar la carpeta del proyecto dentro de `C:\inetpub\wwwroot\`.
2. **Configurar ODBC:**
   * Abrir el *Administrador de orígenes de datos ODBC* (32 bits en sistemas modernos para compatibilidad con drivers de Access).
   * En la pestaña **DNS de sistema**, agregar un nuevo origen usando `Microsoft Access Driver (*.mdb, *.accdb)`.
   * Asignar el nombre **`Flex Control Lap`** y vincularlo a la ruta física del archivo `Flex Control Lap.accdb` (ej. `C:\BD\Flex Control Lap.accdb`).
3. **Ejecución:** Acceder desde el navegador a `http://localhost/Flex%20Control%20Lap/index.asp`.