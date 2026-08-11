-- ============================================================
-- 01_crear_tabla.sql
-- ------------------------------------------------------------
-- Crea la tabla `ventas_tecnologia` e inserta los registros
-- del dataset de practica.
-- Compatible con SQLite y DuckDB.
-- ============================================================

-- Limpieza por si se re-ejecuta
DROP TABLE IF EXISTS ventas_tecnologia;

-- Definicion del esquema
CREATE TABLE ventas_tecnologia (
    id_venta        INTEGER PRIMARY KEY,
    producto        TEXT NOT NULL,
    categoria       TEXT,                      -- admite NULL (dato faltante)
    precio_unitario REAL  NOT NULL CHECK (precio_unitario >= 0),
    cantidad        INTEGER NOT NULL CHECK (cantidad > 0),
    fecha           TEXT NOT NULL,             -- ISO-8601 YYYY-MM-DD
    pais            TEXT NOT NULL
);

-- Insercion del dataset de muestra (27 filas)
INSERT INTO ventas_tecnologia (id_venta, producto, categoria, precio_unitario, cantidad, fecha, pais) VALUES
    (1,  'MacBook Pro 14',         'Laptops',     1299.00, 3, '2026-01-15', 'Colombia'),
    (2,  'iPhone 15 Pro',           'Smartphones',  999.00, 5, '2026-01-16', 'Colombia'),
    (3,  'AirPods Pro 2',           'Auriculares',  249.00, 4, '2026-01-17', 'Mexico'),
    (4,  'Dell XPS 13',             'Laptops',     1199.00, 2, '2026-01-18', 'Argentina'),
    (5,  'iPad Air',                'Tablets',      599.00, 3, '2026-01-19', 'Colombia'),
    (6,  'Samsung Galaxy S24',      'Smartphones',  849.00, 4, '2026-01-20', 'Chile'),
    (7,  'Logitech MX Master 3S',   NULL,            99.00, 5, '2026-01-21', 'Colombia'),
    (8,  'USB-C Cable Pack',        'Cables',        29.00, 10, '2026-01-22', 'Mexico'),
    (9,  'Apple Watch Series 9',    'Smartwatches',  399.00, 3, '2026-01-23', 'Colombia'),
    (10, 'LG UltraFine Monitor',    'Monitores',     649.00, 2, '2026-01-24', 'Argentina'),
    (11, 'Keychron K2',             'Teclados',       89.00, 4, '2026-01-25', 'Colombia'),
    (12, 'Anker Charger 65W',       'Cargadores',     49.00, 8, '2026-01-26', 'Mexico'),
    (13, 'MacBook Air M2',          'Laptops',      1099.00, 5, '2026-01-27', 'Colombia'),
    (14, 'Sony WH-1000XM5',         'Auriculares',   399.00, 3, '2026-01-28', 'Chile'),
    (15, 'Galaxy Tab S9',           'Tablets',       799.00, 3, '2026-01-29', 'Colombia'),
    (16, 'Belkin USB Hub',          NULL,             39.00, 6, '2026-01-30', 'Mexico'),
    (17, 'iPhone 14',               'Smartphones',   699.00, 4, '2026-01-31', 'Colombia'),
    (18, 'Dell UltraSharp 27',      'Monitores',     579.00, 3, '2026-02-01', 'Argentina'),
    (19, 'Logitech G Pro X',        'Teclados',      129.00, 5, '2026-02-02', 'Colombia'),
    (20, 'Apple Pencil 2',          NULL,            129.00, 4, '2026-02-03', 'Mexico'),
    (21, 'Samsung Galaxy Watch 6',  'Smartwatches',  299.00, 4, '2026-02-04', 'Colombia'),
    (22, 'Razer DeathAdder V3',     NULL,            149.00, 5, '2026-02-05', 'Chile'),
    (23, 'Lenovo ThinkPad X1',      'Laptops',      1499.00, 2, '2026-02-06', 'Colombia'),
    (24, 'Google Pixel 8',          'Smartphones',   599.00, 3, '2026-02-07', 'Mexico'),
    (25, 'Bose QC Ultra',           'Auriculares',   429.00, 2, '2026-02-08', 'Argentina'),
    (26, 'MacBook Pro 16',          'Laptops',      2499.00, 1, '2026-02-09', 'Colombia'),
    (27, 'Galaxy Z Fold 5',         'Smartphones',  1799.00, 2, '2026-02-10', 'Mexico');
