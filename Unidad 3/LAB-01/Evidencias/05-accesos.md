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

## Actividad 5 — Accesos exitosos y fallidos

### Preguntas
### La bitácora registra el usuario app_ventasen el intento fallido. ¿Eso prueba que la aplicación de ventas intentó entrar? ¿Qué prueba realmente?
No porque el nombre app_ventas por sí solo no demuestra que haya sido la aplicación de ventas la que intentó conectarse, lo que realmente demuestra es que alguien intentó autenticarse utilizando ese nombre de usuario desde la dirección IP registrada pero la contraseña no fue aceptada.
### ¿Qué información adicional registra PostgreSQL cuando el rol no existe? ¿Por qué aparece en la bitácora y no en el mensaje que recibe el cliente?
PostgreSQL registra que el rol no existe mediante un mensaje adicional que indica Role usuario_inexistente does not exist, esta información aparece en la bitácora del servidor porque es útil para la auditoría, mientras que al cliente se le muestra un mensaje más general de autenticación fallida para evitar revelar información sobre los usuarios existentes.
### ¿Por qué app=[unknown]en el intento fallido, pero app=app-ventas-weben la desconexión?
En el intento fallido la conexión no llegó a establecerse completamente por lo que PostgreSQL no alcanzó a identificar el nombre de la aplicación, en cambio en la conexión exitosa se proporcionó application_name=app-ventas-web que quedó registrado cuando la sesión fue autorizada y al momento de la desconexión.
### ¿Qué patrón de varias líneas te haría sospechar de un ataque de fuerza bruta? Escribe la consulta que contaría los intentos fallidos por usuario.
Un patrón sospechoso sería encontrar muchos intentos de autenticación fallidos en poco tiempo, especialmente desde la misma dirección IP y utilizando diferentes contraseñas o varios nombres de usuario.