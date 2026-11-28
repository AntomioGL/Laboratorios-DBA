### UNIVERSIDAD AUTÓNOMA DE SINALOA
### FACULTAD DE INFORMÁTICA CULIACÁN
### ASIGNATURA:
Gestión de Seguridad y Desempeño de Bases de Datos
### TRABAJO:
LAB-01_Unidad 3
### MAESTRO:
Alexis Moises Montaño Araujo 
### ALUMNO:
Gastelum Landeros Antonio
### GRUPO:
4-1

## Actividad 17 — Reconstruir la cronología y responder a Dirección

| # | Fecha y hora | Usuario | Cliente | Tipo de evento | Qué ocurrió | ¿Exitoso? | Fuente |
|---|---|---|---|---|---|---|---|
| 1 | Según bitácora | postgres | Local | Configuración | Se activó el registro de conexiones y sentencias. | Sí | Bitácora |
| 2 | Según bitácora | app_ventas | 127.0.0.1 | Acceso | La aplicación se conectó correctamente. | Sí | Bitácora |
| 3 | Según bitácora | postgres | Local | Privilegio | Se modificaron los permisos de los usuarios. | Sí | Bitácora |
| 4 | Según bitácora | postgres | Local | Estructura | Se agregó la columna segmento a clientes. | Sí | Bitácora |
| 5 | Actividad 3 | app_ventas | 127.0.0.1 | Datos | Se modificó el RFC por primera vez, sin auditoría. | Sí | No hay evidencia del evento en la bitácora inicial |
| 6 | Según bitácora | app_ventas | 127.0.0.1 | Error | Se registraron intentos fallidos de autenticación. | No | Bitácora |
| 7 | Según bitácora | soporte_ana | 127.0.0.1 | Error | Se intentó eliminar un cliente sin permisos. | No | Bitácora |
| 8 | Actividad 14 | postgres | Local | Datos | Se desactivó el disparador y se modificó el RFC sin generar auditoría. | Sí | Bitácora |

### Responde las cinco preguntas de Dirección (sección 5) solo con la evidencia:

### ¿Quién cambió el RFC la primera vez (Actividad 3)? ¿Y en las Actividades 7, 12 y 14?
Actividad 3: app_ventas realizó el cambio, pero no existe evidencia de auditoría que permita reconstruir completamente el evento.

Actividad 7: app_ventas realizó el cambio mediante la aplicación app-ventas-web.

Actividad 12: app_ventas realizó el cambio y quedó registrado en la tabla de auditoría.

Actividad 14: postgres realizó el cambio después de desactivar el disparador de auditoría.
### ¿Quién cambió el teléfono?
La aplicación app_ventas, mediante el usuario de sesión correspondiente.
### ¿Hubo intentos de acceso fallidos? ¿De qué usuarios y desde dónde?
Sí. Se registraron dos intentos fallidos app_ventas, con contraseña incorrecta y usuario_inexistente, cuyo rol no existía,
### ¿Qué valor tenía el RFC antes de cada cambio?
Actividad 3: No hay evidencia del valor anterior en la bitácora porque todavía no estaba configurada la auditoría de cambios.

Actividad 7: GAMA780912XYZ.

Actividad 12: GAMA780912XYZ.

Actividad 14: GAMA780912ZZZ, según el resultado de la Actividad 12.