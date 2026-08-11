-- ============================================================
-- 05_agregacion_ingresos.sql
-- ------------------------------------------------------------
-- Pregunta de negocio:
--   "Quiero ver los ingresos totales generados por categoria
--    para decidir donde invertir mas en inventario."
--
-- Formula:
--   ingresos_totales = SUM(precio_unitario * cantidad)
-- ============================================================

SELECT
    categoria,
    SUM(precio_unitario * cantidad) AS ingresos_totales,
    COUNT(*)                        AS numero_ventas
FROM ventas_tecnologia
GROUP BY categoria
ORDER BY ingresos_totales DESC;
