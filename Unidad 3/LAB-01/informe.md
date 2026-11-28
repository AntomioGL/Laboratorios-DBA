# Informe

## 1. Despliegue y situación inicial
Se trabajó con PostgreSQL 16 y la base de datos comercial, utilizando una sesión de administrador y otra de conexión por red. Inicialmente, el servidor no registraba las conexiones ni las sentencias SQL, por lo que no era posible identificar quién realizaba los cambios, desde dónde ni conocer los valores anteriores de los datos.

## 2. Configuración aplicada
Se activó logging_collector, que requirió reiniciar el servidor, y se habilitaron log_connections, log_disconnections y log_statement, que se aplicaron mediante recarga. También se configuró log_line_prefix para registrar el usuario, la aplicación, la dirección IP y la fecha. Finalmente, se cambió la autenticación de las conexiones TCP a scram-sha-256 para exigir contraseñas.

## 3. Eventos observados
Durante el laboratorio se registraron conexiones exitosas y fallidas, cambios de privilegios, modificaciones de estructura, actualizaciones de datos y errores por falta de permisos. También se utilizó pg_stat_activity para observar las sesiones activas y las consultas que estaban ejecutándose.

## 4. Auditoría del dato
Se creó el esquema auditoria, la tabla cambios_clientes y una función con un disparador que almacena los valores anteriores y posteriores de cada modificación. Mediante SECURITY DEFINER se permitió que la función utilizara los permisos de su propietario, mientras que session_user conservó la identidad del usuario que inició la conexión. En el incidente auditado se identificó que app_ventas cambió el RFC del cliente 3 de GAMA780912XYZ a GAMA780912ZZZ.

## 5. Limitaciones
La auditoría no registra las consultas SELECT cuando se utiliza log_statement = 'mod'. Además, las actualizaciones masivas generan muchos registros y un administrador puede desactivar el disparador para realizar cambios sin registrarlos en la tabla de auditoría. Los eventos anteriores a la configuración tampoco pueden recuperarse.

## 6. Riesgos de la bitácora
La bitácora puede exponer información sensible, como contraseñas escritas directamente en sentencias SQL, y puede perderse por fallas o reinstalaciones del servidor. Para reducir estos riesgos, se exportó el archivo sustituyendo la contraseña por <REDACTED>, se generó un hash SHA-256 y se propuso conservar una copia en un sistema externo protegido.

## 7. Cronología y conclusión
La reconstrucción de los eventos permitió identificar conexiones, errores y modificaciones realizadas en la base de datos. Se comprobó que PostgreSQL puede demostrar quién modificó un dato sensible, cuándo ocurrió y cuál era su valor anterior, siempre que la auditoría estuviera configurada previamente y que las evidencias se mantengan protegidas.

## Preguntas de reflexión
### 1. ¿Por qué la auditoría no puede configurarse después de un incidente para investigarlo?
Porque los eventos que no fueron registrados en el momento en que ocurrieron no pueden recuperarse posteriormente.

### 2. ¿Por qué conviene que la bitácora la administre el propio servidor y no el mecanismo de despliegue?
Porque PostgreSQL puede administrar sus archivos, controlar su rotación y mantener registros de manera independiente del contenedor o servicio que lo ejecuta.

### 3. ¿Por qué el prefijo de línea es tan importante como el nivel de log_statement?
Porque el nivel determina qué sentencias se registran, mientras que el prefijo permite identificar quién las ejecutó, cuándo y desde dónde.

### 4. ¿Qué diferencia práctica hay entre registrar la sentencia y registrar el cambio en el dato?
La bitácora registra la instrucción SQL ejecutada, mientras que la auditoría conserva los valores anteriores y posteriores del registro modificado.

### 5. ¿Qué evidencia ofrece pg_stat_activity que no ofrece la bitácora, y viceversa?
pg_stat_activity muestra las sesiones y consultas que están activas en ese momento. La bitácora conserva un historial de eventos que ya ocurrieron.

### 6. Si el administrador puede cambiar log_statement a none y desactivar el disparador, ¿quién audita al administrador?
Un área independiente de seguridad o auditoría debe supervisar al administrador y conservar los registros en un sistema externo al servidor, evitando que una sola persona controle y modifique todas las evidencias.
