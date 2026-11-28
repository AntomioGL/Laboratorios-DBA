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

## Actividad 13 — Altas y bajas

### Preguntas
### El cliente Pedro Ruizya no existe clientes. ¿Dónde queda evidencia de que existió y de sus datos?
En la tabla auditoria.cambios_clientes donde se conservan sus datos en formato JSONB incluyendo su RFC aunque haya sido eliminado de clientes.
### ¿Por qué ip_clienteestá vacío en los eventos 2 y 3?
Porque las operaciones fueron realizadas desde la sesión local del administrador mediante un socket no mediante una conexión TCP/IP.
### La política de retención de la Unidad II pide eliminar datos cuando ya no sean necesarios. ¿Qué conflicto aparece? ¿Quién debe resolverlo?
Existe un conflicto entre eliminar los datos personales y conservar evidencias para auditorías.