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

## Actividad 10 — Diseñar y crear el registro de auditoría

### Tabla
| Campo | Tipo | ¿Qué pregunta responde? | ¿Puede ser nulo? ¿Por qué? |
|---|---|---|---|
| `id_evento` | BIGSERIAL | ¿Cuál es el identificador del evento? | No, es la llave primaria. |
| `momento` | TIMESTAMPTZ | ¿Cuándo ocurrió el cambio? | No, tiene un valor predeterminado. |
| `usuario_sesion` | TEXT | ¿Qué usuario inició la sesión? | No, identifica al usuario de conexión. |
| `usuario_efectivo` | TEXT | ¿Qué usuario ejecutó realmente la operación? | No, permite identificar el contexto efectivo. |
| `aplicacion` | TEXT | ¿Desde qué aplicación se realizó el cambio? | Sí, porque puede no proporcionarse un nombre de aplicación. |
| `ip_cliente` | INET | ¿Desde qué dirección IP se realizó la conexión? | Sí, porque una conexión local mediante socket puede no tener IP. |
| `operacion` | TEXT | ¿Qué tipo de operación se realizó? | No, permite identificar INSERT, UPDATE o DELETE. |
| `id_cliente` | BIGINT | ¿Qué cliente fue modificado? | Sí, para permitir eventos sin un identificador disponible. |
| `valores_antes` | JSONB | ¿Qué valores tenía el registro antes del cambio? | Sí, porque en una inserción no existe un estado anterior. |
| `valores_despues` | JSONB | ¿Qué valores quedaron después del cambio? | Sí, porque en una eliminación no existe un estado posterior. |

### Preguntas
### ¿Por qué momento usa TIMESTAMPTZ y no TIMESTAMP?
Porque TIMESTAMPTZ permite almacenar los momentos considerando la zona horaria y representar correctamente los eventos entre diferentes zonas horarias.
### ¿Por qué se guarda el registro completo en JSONBy no solo la columna que cambió?
Porque almacenar el registro completo permite conservar todos los datos del cliente antes y después de una modificación, esto facilita las investigaciones permite identificar exactamente qué información cambió y ayuda a recuperar los valores originales. 
### La tabla de auditoría también contiene RFC. ¿Qué implica eso para su clasificación y su control de acceso?
Implica que la tabla de auditoría contiene información confidencial de los clientes y debe protegerse adecuadamente.