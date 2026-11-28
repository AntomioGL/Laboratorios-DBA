# LAB-01 — Bitácoras y auditoría del dato en PostgreSQL
### ASIGNATURA:
Gestión de Seguridad y Desempeño de Bases de Datos   
### Alumno: 
Antonio Gastelum Landeros

## Introducción

En este laboratorio se realizaron diferentes pruebas para conocer cómo PostgreSQL registra las conexiones, los errores y las modificaciones en una base de datos. También se implementó un sistema de auditoría mediante funciones y disparadores, con el objetivo de guardar los valores anteriores y posteriores de los registros de clientes y poder identificar quién realizó los cambios.

## Entorno de trabajo

Se utilizó PostgreSQL 16 con la base de datos `comercial`. Para realizar las actividades se trabajó con una sesión de administrador y conexiones por red para simular el funcionamiento de la aplicación de ventas y el usuario de soporte. Se utilizaron consultas SQL y comandos de `psql` para configurar la bitácora, administrar los permisos y comprobar los registros de auditoría.

## Archivos

### sql
Contiene los scripts utilizados para configurar la bitácora, administrar privilegios y crear el sistema de auditoría.
### Evidencias
Incluye los archivos Markdown de las actividades, con sus comandos, resultados y explicaciones, además de la bitácora exportada y su hash SHA-256.
## Actividades realizadas

En la primera parte del laboratorio se revisó y configuró el registro de PostgreSQL para identificar conexiones exitosas y fallidas, cambios de permisos, modificaciones y errores. Posteriormente, se creó un esquema de auditoría con una tabla, una función y un disparador para guardar los cambios realizados en los registros de clientes. También se realizaron pruebas para comprobar la protección de la auditoría y sus limitaciones. Finalmente, se exportó la bitácora, se generó su hash SHA-256 y se reconstruyó la cronología de los eventos para responder las preguntas del escenario.
