-- ============================================================
-- 06_filtro_having.sql
-- ------------------------------------------------------------
-- Pregunta de negocio:
--   "Necesito enfocar los esfuerzos comerciales solo en las
--    categorias que movieron mas de $10,000 en el periodo."
--
-- Nota:
--   WHERE no puede filtrar agregaciones -> usamos HAVING.
-- ============================================================

SELECT
    categoria,
    SUM(precio_unitario * cantidad) AS ingresos_totales,
    COUNT(*)                        AS numero_ventas
FROM ventas_tecnologia
GROUP BY categoria
HAVING SUM(precio_unitario * cantidad) > 10000
ORDER BY ingresos_totales DESC;
