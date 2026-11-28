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

## Actividad 9 — Sesiones activas con pg_stat_activity

### Preguntas
### ¿Qué columna permite relacionar una sesión con sus líneas de bitácora?
La columna pid permite relacionar una sesión activa con sus líneas de bitácora porque identifica el proceso de PostgreSQL que atiende la conexión. 
### Después de que termine el reporte, ¿qué fuente conserva evidencia de que existió?
La bitácora del servidor conserva la evidencia de que existió la sesión porque registra eventos como la conexión, la autenticación, la autorización y la desconexión del usuario.
### ¿Por qué client_addraparece vacío en la sesión del administrador?
Porque la sesión del administrador se conecta localmente mediante un socket de PostgreSQL y no mediante una conexión TCP/IP.