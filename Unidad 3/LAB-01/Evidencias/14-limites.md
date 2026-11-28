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

## Actividad 15 — Límites: lecturas y volumen

### Preguntas
### Si clientes tuviera un millón de registros, ¿qué ocurriría con la auditoría tras un UPDATE pecado WHERE?
Se generarían un millón de registros de auditoría, aumentando considerablemente el espacio de almacenamiento.
### Propón quién podría autorizar la depuración de auditoria.cambios_clientes.
La depuración debería ser autorizada por el responsable de seguridad o auditoría, junto con el área encargada de protección de datos.
### ¿Por qué log_statement = 'all'puede convertir la bitácora en un nuevo depósito de datos sensibles?
Porque registraría todas las consultas, incluyendo las que contienen RFC, teléfonos y otros datos personales, aumentando el riesgo de exposición de información.