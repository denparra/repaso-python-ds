"""
run_all.py
=========================================================
Ejecuta los 6 queries SQL del repo sobre la tabla
ventas_tecnologia y muestra los resultados en consola.

Uso:
    python scripts/run_all.py

Requisitos:
    - pandas
    - sqlite3 (built-in)
"""
from pathlib import Path
import sqlite3
import pandas as pd

# ----------------------------------------------------------
# Rutas (relativas a la raiz del repo)
# ----------------------------------------------------------
ROOT     = Path(__file__).resolve().parent.parent
DATA_CSV = ROOT / "data" / "ventas_tecnologia.csv"
SQL_DIR  = ROOT / "sql"


# ----------------------------------------------------------
# Carga de datos
# ----------------------------------------------------------
def load_csv_into_sqlite(csv_path: Path, conn: sqlite3.Connection) -> int:
    """Carga el CSV como tabla SQL en la conexion dada. Devuelve filas."""
    df = pd.read_csv(csv_path)
    df.to_sql("ventas_tecnologia", conn, index=False, if_exists="replace")
    return len(df)


def run_sql_file(conn: sqlite3.Connection, sql_path: Path) -> pd.DataFrame:
    """Ejecuta un archivo .sql y devuelve el resultado como DataFrame."""
    sql_text = sql_path.read_text(encoding="utf-8")
    return pd.read_sql_query(sql_text, conn)


# ----------------------------------------------------------
# Definicion de las 6 consultas (referencian los .sql)
# ----------------------------------------------------------
QUERIES = [
    ("Tarea 1 · Seleccion simple",      "02_seleccion_simple.sql"),
    ("Tarea 2 · Filtrado Colombia > 500", "03_filtrado_critico.sql"),
    ("Tarea 3 · Busqueda de nulos",     "04_busqueda_nulos.sql"),
    ("Tarea 4 · Ingresos por categoria","05_agregacion_ingresos.sql"),
    ("Tarea 5 · Categorias premium",    "06_filtro_having.sql"),
]


# ----------------------------------------------------------
# Ejecucion principal
# ----------------------------------------------------------
def main() -> None:
    if not DATA_CSV.exists():
        raise FileNotFoundError(f"No se encontro el CSV en: {DATA_CSV}")

    conn = sqlite3.connect(":memory:")
    n = load_csv_into_sqlite(DATA_CSV, conn)
    print(f"\n[OK] {n} filas cargadas desde {DATA_CSV.name}\n")

    for label, filename in QUERIES:
        sql_path = SQL_DIR / filename
        if not sql_path.exists():
            print(f"[SKIP] {label}: no se encontro {filename}")
            continue

        print("=" * 70)
        print(f"  {label}")
        print("=" * 70)
        df = run_sql_file(conn, sql_path)
        with pd.option_context("display.max_rows", 50, "display.width", 120):
            print(df.to_string(index=False))
        print(f"\nFilas retornadas: {len(df)}\n")

    conn.close()


if __name__ == "__main__":
    main()
