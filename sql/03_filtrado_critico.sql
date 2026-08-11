-- ============================================================
-- 03_filtrado_critico.sql
-- ------------------------------------------------------------
-- Pregunta de negocio:
--   "El equipo de Colombia necesita revisar todas las ventas
--    de productos premium (precio unitario > $500) para
--    analisis de mercado."
-- ============================================================

SELECT
    id_venta,
    producto,
    categoria,
    precio_unitario,
    cantidad,
    fecha
FROM ventas_tecnologia
WHERE pais = 'Colombia'
  AND precio_unitario > 500
ORDER BY precio_unitario DESC;
