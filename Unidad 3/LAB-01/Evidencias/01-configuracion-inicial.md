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

## Actividad 1 — Revisar la configuración de registro por defecto

### Preguntas
### Con esta configuración, ¿se registra quién se conecta?
No, porque log_connections está desactivado (off), por lo que PostgreSQL no registra normalmente los eventos de conexión. Esto dificulta saber quién se conectó al servidor.
### ¿Se registran las sentencias UPDATE?
No, porque log_statement está configurado en none, lo que significa que no se registran las sentencias SQL ejecutadas de manera general. Por lo tanto, no se puede identificar un cambio realizado mediante un UPDATE con esta configuración.
### ¿La línea de bitácora incluye el usuario o la dirección IP del cliente?
No. El parámetro log_line_prefix está configurado como %t, que únicamente muestra la hora en que se genera el registro, pero no incluye el nombre del usuario ni la dirección IP del cliente.
#### ¿En qué zona horaria se registran los eventos? ¿Por qué importa al reconstruir una cronología?
Los eventos se registran utilizando la zona horaria America/Chihuahua. Es importante conocerla porque permite ubicar correctamente la hora en que ocurrieron los eventos y relacionarlos con otros registros, evitando confusiones al reconstruir una cronología.
### Con logging_collector = off, ¿quién decide dónde terminar la bitácora: PostgreSQL o el mecanismo con que se desplegó el servidor?
En este caso, logging_collector está activado (on), por lo que PostgreSQL utiliza su propio recolector de registros y puede administrar el almacenamiento de las bitácoras mediante parámetros como log_directory y log_filename. Si estuviera desactivado, el destino final dependería del mecanismo con el que se ejecuta el servidor, como Docker o el sistema operativo.