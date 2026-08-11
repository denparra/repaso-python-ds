# 03 · Cómo definir problemas de datos con claridad

> **Rama:** `03-definir-problemas-datos`
> **Unidad:** 3 de 3 del Módulo 0 (Data Science II)
> **← Volver al landing:** [README de `main`](https://github.com/denparra/repaso-python-ds#readme)
> **🚧 Estado:** scaffold — el contenido se completará cuando se desarrolle la unidad.

Práctica de **definición de problemas de datos** correspondiente a la Unidad 3 de la materia *Data Science II (Machine Learning)* de Coderhouse.

> **Estado:** 🚧 Repositorio scaffold — el contenido se completará cuando se desarrolle la unidad.

## Objetivo

Aprender a **formular un problema de datos** antes de escribir una sola línea de código. La mayoría de proyectos de ML fallan no por falta de modelos, sino por **preguntas mal planteadas**.

## Estructura del repositorio

```
problemas-datos-ds/
├── README.md                          ← este archivo
├── .gitignore
├── templates/                         ← plantillas reutilizables
│   ├── problem_statement.md           ← plantilla de "Statement of Work"
│   └── metricas_exito.md              ← plantilla de métricas
├── casos-practicos/                   ← casos para practicar (TBD)
│   └── README.md
└── docs/                              ← apuntes por tema (TBD)
    └── README.md
```

## Cómo usar este repo

1. **Leé los apuntes** en `docs/` cuando estén disponibles.
2. **Estudiá los casos prácticos** en `casos-practicos/`.
3. **Usá las plantillas** en `templates/` para tus propios proyectos.
4. **Iterá** sobre la definición hasta que sea testeable y medible.

## Temas cubiertos (plan)

- [ ] Diferencia entre pregunta de negocio y pregunta de datos.
- [ ] Marco SMART aplicado a problemas de datos.
- [ ] Definición de variable objetivo (target) y features.
- [ ] Tipos de problema: clasificación, regresión, clustering, detección de anomalías.
- [ ] Métricas de éxito: accuracy, precision/recall, RMSE, MAE, F1.
- [ ] Alcance: qué datos hay, qué datos faltan, qué se puede inferir.
- [ ] Criterios de viabilidad técnica y de negocio.
- [ ] Plantilla de "Problem Statement" para un proyecto de datos.
- [ ] Anti-patrones: "quiero usar deep learning" sin tener claro el target.

## Conexión con el resto del curso

| Unidad | Aporte | Relación con esta |
|---|---|---|
| 01 · Python | Herramientas para manipular datos. | Esta unidad define **qué** se manipula. |
| 02 · SQL | Herramientas para extraer datos. | Esta unidad define **de dónde** vienen y por qué. |
| **03 · Esta** | Marco para **formular el problema**. | Cierra el triángulo: **qué + de dónde + por qué**. |
| 04 · ML (modulo 1) | Algoritmos de modelado. | Esta unidad define **qué modelo** tiene sentido. |

## Recursos preliminares

- 📖 *Data Science for Business* — Foster Provost & Tom Fawcett (Cap. 1-2).
- 📖 *Designing Machine Learning Systems* — Chip Huyen (Cap. 1 y 2).
- 🌐 [Google's "People + AI Guidebook"](https://pair.withgoogle.com/guidebook/)
- 🎥 [StatQuest — Statistics and Machine Learning (YouTube)](https://www.youtube.com/@statquest)
- 📝 [Kaggle — Problem Definition Tutorials](https://www.kaggle.com/learn)

## Licencia

MIT — usar libremente para aprender y enseñar.
