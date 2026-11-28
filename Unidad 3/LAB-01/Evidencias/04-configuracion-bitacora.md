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

## Actividad 4 — Configurar la bitácora

### Preguntas
### ¿Por qué el proceso que registra el cambio es el principal y no tu sesión?
Porque los cambios de configuración se aplican desde el proceso principal de PostgreSQL al recibir la señal de recarga.
### ¿Qué pasaría si alguien ejecutara ALTER SYSTEM SET log_statement = 'none'? ¿Quedaría rastro?
Se dejaría de registrar la mayoría de las sentencias SQL una vez que el cambio se aplicara, lo que dificultaría la auditoría de las acciones posteriores, podría quedar un registro del cambio de configuración indicando que log_statement fue modificado a none, siempre que la bitácora estuviera funcionando y el cambio se registrara correctamente.
### ¿Por qué no se recomienda editar postgresql.auto.confa mano?
No se recomienda porque este archivo es administrado por PostgreSQL y almacena cambios realizados mediante ALTER SYSTEM, modificarlo manualmente puede provocar errores de configuración, inconsistencias o dificultar el control de los cambios.