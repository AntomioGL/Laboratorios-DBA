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

## Actividad 8 — Errores y operaciones rechazadas

### Preguntas
### ¿El intento de soporte_anaprovocar algún daño? ¿Por qué debe auditarse de todos los modos?
No provocó ningún daño en la base de datos, porque PostgreSQL rechazó la operación al detectar que el usuario no tenía permisos para borrar registros de la tabla clientes, aun asi el intento debe auditarse porque permite identificar acciones no autorizadas, conocer qué usuario las intentó realizar y detectar posibles errores o comportamientos sospechosos. 
### ¿Qué diferencia hay entre un error de autorización (esta actividad) y uno de autenticación (Actividad 5)?
Un error de autenticación ocurre cuando una persona o aplicación no logra demostrar su identidad al intentar conectarse y un error de autorización ocurre cuando el usuario sí logró conectarse pero intenta realizar una operación para la que no tiene permisos.
### ¿Qué indica el error de DROP ROLEsobre el orden correcto para dar de baja a un usuario?
Indica que no se puede eliminar un rol mientras todavía tenga privilegios u otros objetos dependientes.