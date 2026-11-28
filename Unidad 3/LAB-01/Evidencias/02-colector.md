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

## Actividad 2 — Que el servidor administre su propia bitácora

### Preguntas
### ¿Por qué logging_collectorrequiere reiniciar y log_statementsolo recargar?
logging_collector requiere reiniciar PostgreSQL porque es un parámetro que se inicializa cuando arranca el servidor, en cambio, log_statement puede cambiarse mediante una recarga de configuración, ya que PostgreSQL puede aplicar ese cambio sin detener el servicio.
### ¿Qué tiene que la bitácora se lea con SQL y no ventaja con una herramienta del sistema operativo o del contenedor? ¿Qué riesgo presenta?
La ventaja es que permite consultar y filtrar la bitácora directamente desde PostgreSQL sin tener que entrar al sistema operativo o al contenedor, el riesgo es que se puede exponer información sensible de los registros si se permite que usuarios sin autorización consulten la bitácora.
### ¿Quién debería poder consultar dba.bitacora?
La vista dba.bitacora debería ser consultada únicamente por el administrador de la base de datos o por personal autorizado para realizar auditorías, ya que contiene información sobre conexiones, errores y actividad del servidor que podría ser sensible.