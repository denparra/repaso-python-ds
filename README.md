# Repositorio de repasos · Módulo 0 · Data Science II

> **Repo umbrella** con las 3 unidades del Módulo 0 (repaso previo a Machine Learning).
> Cada unidad vive en su **propia rama**. Este `main` es la página de inicio.

## Unidades

| # | Unidad | Rama | Contenido |
|---|---|---|---|
| **01** | Repaso de Python para análisis de datos | [`01-repaso-python`](https://github.com/denparra/repaso-python-ds/tree/01-repaso-python) | Notebook + apunte de Python básico. |
| **02** | Sintaxis SQL fundamental para consultar tablas | [`02-sql-fundamentos`](https://github.com/denparra/repaso-python-ds/tree/02-sql-fundamentos) | Queries SQL, datos de muestra, notebook. |
| **03** | Cómo definir problemas de datos con claridad | [`03-definir-problemas-datos`](https://github.com/denparra/repaso-python-ds/tree/03-definir-problemas-datos) | Plantillas y casos para definir proyectos. |

## ¿Cómo navegar?

```bash
# Clonar el repo
git clone https://github.com/denparra/repaso-python-ds.git
cd repaso-python-ds

# Listar las ramas disponibles
git branch -a

# Cambiar a la unidad que quieras estudiar
git checkout 01-repaso-python    # Python
git checkout 02-sql-fundamentos  # SQL
git checkout 03-definir-problemas-datos  # Definición de problemas
```

## ¿Por qué un solo repo con ramas?

Porque las 3 unidades son **parte del mismo curso** y el repo se subió a GitHub como una sola pieza. Cada rama contiene la práctica completa de su unidad, sin contaminarse con el contenido de las otras.

## Estructura típica de cada rama

```
rama-cualquiera/
├── README.md        ← portada + cómo ejecutar
├── .gitignore
├── data/            ← (cuando aplique) datasets de muestra
├── notebooks/       ← Jupyter Notebooks
├── scripts/         ← scripts ejecutables
├── sql/             ← (solo en 02) archivos .sql numerados
├── docs/            ← apuntes por tarea
├── templates/       ← (solo en 03) plantillas reutilizables
└── casos-practicos/ ← (solo en 03) casos para practicar
```

## Orden de estudio sugerido

```
       01 (Python)            herramientas para manipular
            │
            ▼
       ┌────┴────┐
       ▼         ▼
   02 (SQL)   03 (Problemas)
   extraer     formular
       │         │
       └────┬────┘
            ▼
       MODULO 1  →  Machine Learning con Scikit-Learn
```

## Materia

- **Carrera:** Data Scientist — Coderhouse
- **Curso:** Data Science II — Machine Learning
- **Cohorte:** Jul–Nov 2026
- **Estudiante:** @denparra
