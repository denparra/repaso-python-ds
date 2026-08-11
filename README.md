# 02 · Sintaxis SQL fundamental para consultar tablas

> **Rama:** `02-sql-fundamentos`
> **Unidad:** 2 de 3 del Módulo 0 (Data Science II)
> **← Volver al landing:** [README de `main`](https://github.com/denparra/repaso-python-ds#readme)

Práctica de **SQL fundamental** correspondiente a la Unidad 2 de la materia *Data Science II (Machine Learning)* de Coderhouse.

## Objetivo

Practicar las 6 consultas básicas de SQL aplicadas a un caso real de e-commerce de tecnología, simulando el flujo de exploración inicial que hace un Data Scientist antes de modelar:

1. Selección simple (`SELECT` + `ORDER BY`)
2. Filtrado con condiciones combinadas (`WHERE` + `AND`)
3. Búsqueda de valores nulos (`IS NULL`)
4. Agregación por categoría (`GROUP BY` + `SUM`/`COUNT`)
5. Filtro de grupos agregados (`HAVING`)
6. Puente a Pandas (`pd.read_sql_query`)

## Estructura del repositorio

```
consultas-sql-ds/
├── README.md                          ← este archivo
├── .gitignore
├── data/
│   └── ventas_tecnologia.csv          ← 27 filas de muestra
├── sql/
│   ├── 01_crear_tabla.sql             ← schema + INSERT de los datos
│   ├── 02_seleccion_simple.sql
│   ├── 03_filtrado_critico.sql
│   ├── 04_busqueda_nulos.sql
│   ├── 05_agregacion_ingresos.sql
│   └── 06_filtro_having.sql
├── notebooks/
│   └── consultas.ipynb                ← Jupyter notebook con las 6 consultas
└── scripts/
    └── run_all.py                     ← ejecuta los 6 .sql en consola
```

## Cómo ejecutar

### Opción A — Notebook (recomendado)

```bash
# Desde la raiz del repo:
jupyter notebook notebooks/consultas.ipynb
```

El notebook carga el CSV en SQLite en memoria y ejecuta cada consulta en celdas separadas, mostrando el resultado como DataFrame.

### Opción B — Script Python

```bash
python scripts/run_all.py
```

El script imprime los 5 resultados en consola (no incluye la creación de tabla porque carga directo del CSV).

### Opción C — SQLite CLI (avanzado)

```bash
sqlite3 ventas.db < sql/01_crear_tabla.sql
sqlite3 ventas.db < sql/05_agregacion_ingresos.sql
```

## Esquema de la tabla

```sql
CREATE TABLE ventas_tecnologia (
    id_venta        INTEGER PRIMARY KEY,
    producto        TEXT NOT NULL,
    categoria       TEXT,                  -- admite NULL
    precio_unitario REAL NOT NULL,
    cantidad        INTEGER NOT NULL,
    fecha           TEXT NOT NULL,         -- ISO-8601
    pais            TEXT NOT NULL
);
```

## Conexión con Machine Learning

| Concepto SQL | Aparece en ML como... |
|---|---|
| `SELECT`, `WHERE` | Filtrado del dataset antes de entrenar. |
| `GROUP BY` | Construcción de features agregadas (`mean` por categoría). |
| `JOIN` | Cruzar tablas de clientes × productos × ventas. |
| `CASE WHEN` | Binarización / discretización de variables contínuas. |
| `NULL` handling | Imputación (media, mediana, modelo). |
| `pd.read_sql_query` | Puente directo SQL → DataFrame → modelo. |

> SQL es el **80% del trabajo de un Data Scientist** en producción. Los modelos son la parte visible del iceberg; la extracción y limpieza de datos es la base sumergida.

## Recursos

- 🎥 [SQL Tutorial - freeCodeCamp (YouTube)](https://www.youtube.com/watch?v=HXV3zeQKqGY)
- 🌐 [SQLBolt — lecciones interactivas](https://sqlbolt.com/)
- 🌐 [SQLiteOnline — sandbox online](https://sqliteonline.com/)
- 📖 *Use The Index, Luke!* — Markus Winand (gratis online, sobre performance de queries).

## Licencia

MIT — usar libremente para aprender y enseñar.
