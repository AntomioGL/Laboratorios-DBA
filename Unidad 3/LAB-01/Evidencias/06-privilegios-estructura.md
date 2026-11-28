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

## Actividad 6 — Cambios de privilegios y de estructura

### Preguntas
### ¿Qué tipo de evento es cada una de las tres primeras sentencias (privilegio o estructura)?
El REVOKE y el GRANT son eventos de privilegios porque quitan y conceden permisos a los usuarios, en cambio el ALTER TABLE es un evento de estructura, porque modifica la definición de la tabla clientes al agregar una nueva columna.
### ¿Por qué GRANTy REVOKE quedan registrados con log_statement = 'ddl'?
Porque PostgreSQL considera las sentencias GRANT y REVOKE parte de las operaciones DDL ya que modifican los permisos y la configuración de acceso a los objetos de la base de datos.
### Si la bitácora contiene contraseñas, ¿quién debería poder leerla? Relaciónalo con la gestión de secretos de la Unidad II.
La bitácora debe ser accesible únicamente para el DBA y el personal autorizado para realizar auditorías, ya que puede contener contraseñas y otros datos sensibles.