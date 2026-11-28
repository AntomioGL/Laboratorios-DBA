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

## Actividad 12 — El incidente auditado

### Preguntas
### Compara tus hipótesis de la Actividad 11 con este resultado.
Se confirmó que la auditoría funciona correctamente, ya que registra quién realizó el cambio, cuándo, desde qué aplicación e IP, además de guardar los valores anteriores y posteriores del RFC.
### Escribe la sentencia UPDATEque restauraría el valor anterior.
````sql
UPDATE clientes
SET rfc = 'GAMA780912XYZ'
WHERE id = 3;
````
### ¿Qué columna conserva más valor para una investigación: aplicaciono ip_cliente? ¿Cuál puede falsificar al cliente con más facilidad?
ip_cliente aporta mayor evidencia técnica sobre el origen de la conexión, application_name es más fácil de falsificar porque el cliente puede elegir su nombre al conectarse.