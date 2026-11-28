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

## Actividad 3 — El incidente sin bitácora

### Preguntas
### ¿Puedes demostrar quién modificó el RFC?
No porque PostgreSQL no tenía configurado el registro de conexiones ni de sentencias SQL.
### ¿Puedes demostrar que el cambio no lo hizo soporte_ana?
No porque al no existir registros suficientes de la actividad, no se puede demostrar quién realizó el cambio ni descartar que haya sido otro usuario.
### Los privilegios de la Unidad II, ¿impidieron el cambio? ¿Debían impedirlo?
No porque el usuario app_ventas tiene permisos de SELECT y UPDATE sobre la tabla clientes, por lo que podía modificar el RFC.
### ¿Qué tendría que haber estado configurado antes del incidente?
Antes del incidente debían estar habilitados los registros de conexiones y desconexiones, así como el registro de las sentencias SQL. 