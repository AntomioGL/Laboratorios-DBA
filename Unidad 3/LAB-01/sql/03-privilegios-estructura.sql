--Nombre: Antonio Gastelum Landeros
--Grupo: 4-1
--Trabajo: LAB-01_Unidad 3

-- Actividad 6 — Cambios de privilegios y de estructura

REVOKE UPDATE ON clientes FROM soporte_ana;
GRANT UPDATE ON clientes TO app_ventas;
ALTER TABLE clientes ADD COLUMN segmento VARCHAR(20);

CREATE ROLE rol_temporal LOGIN PASSWORD 'Temporal_Practica_2026';
DROP ROLE rol_temporal;

SELECT linea FROM dba.bitacora WHERE linea LIKE '%statement:%' ORDER BY num;

