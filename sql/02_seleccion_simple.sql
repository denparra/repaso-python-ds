-- ============================================================
-- 02_seleccion_simple.sql
-- ------------------------------------------------------------
-- Pregunta de negocio:
--   "Necesito el catalogo de productos con sus precios,
--    ordenados alfabeticamente para enviar al equipo de marketing."
-- ============================================================

SELECT
    producto,
    precio_unitario
FROM ventas_tecnologia
ORDER BY producto ASC;
