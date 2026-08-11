-- ============================================================
-- 04_busqueda_nulos.sql
-- ------------------------------------------------------------
-- Pregunta de negocio:
--   "Auditoria: ¿cuantos registros quedaron sin categoria?
--    El equipo de ingenieria suele olvidar este campo."
-- ============================================================

SELECT
    id_venta,
    producto,
    precio_unitario,
    cantidad,
    fecha,
    pais
FROM ventas_tecnologia
WHERE categoria IS NULL
ORDER BY fecha;
