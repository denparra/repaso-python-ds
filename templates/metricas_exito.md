# Plantilla · Métricas de éxito

> Elegí la métrica ANTES de entrenar. Si cambiás la métrica después de ver los resultados, dejás de hacer ciencia.

## Para problemas de CLASIFICACIÓN

### Métricas base

| Métrica | Fórmula | Cuándo usarla |
|---|---|---|
| **Accuracy** | `(TP + TN) / total` | Cuando las clases están balanceadas. |
| **Precision** | `TP / (TP + FP)` | Cuando los falsos positivos son costosos (ej. spam). |
| **Recall (sensibilidad)** | `TP / (TP + FN)` | Cuando los falsos negativos son costosos (ej. fraude, cáncer). |
| **F1-score** | `2 * (P * R) / (P + R)` | Cuando querés balancear P y R. |
| **ROC-AUC** | área bajo curva ROC | Para comparar modelos independientes del threshold. |
| **PR-AUC** | área bajo curva Precision-Recall | Cuando hay desbalance de clases. |

### Matriz de confusión

```
                 Predicho
                  Pos    Neg
Real  Pos        [ TP  | FN ]
      Neg        [ FP  | TN ]
```

### ¿Qué métrica elijo primero?

```
                Costo de FP            Costo de FN
                (falsa alarma)         (no detectado)
                bajo/alto              bajo/alto
                  │                      │
FP alto + FN bajo → Precision           → Recall
FP bajo + FN alto → Recall              → Precision
Ambos altos       → F1-score           → F1-score
```

## Para problemas de REGRESIÓN

| Métrica | Fórmula | Interpretación | Sensible a outliers |
|---|---|---|---|
| **MAE** | `mean(|y - ŷ|)` | Error promedio en unidades de y. | No |
| **RMSE** | `sqrt(mean((y - ŷ)²))` | Penaliza errores grandes. | Sí |
| **MAPE** | `mean(|y - ŷ| / |y|)` | Error porcentual. | No (pero explota si y=0) |
| **R²** | `1 - SS_res/SS_tot` | Varianza explicada. | Sí |

## Para problemas de CLUSTERING

| Métrica | Rango | Cuándo usarla |
|---|---|---|
| **Silhouette** | [-1, 1] | Sin etiquetas, mide cohesión vs separación. |
| **Davies-Bouldin** | [0, ∞) | Menor es mejor. |
| **Inertia (WCSS)** | [0, ∞) | Para el método del codo. |

## Anti-patrones

- ❌ Cambiar la métrica después de ver el resultado → "moving the goalposts".
- ❌ Optimizar accuracy con clases desbalanceadas (ej. 99% negativos → predecir siempre "no").
- ❌ Reportar solo la mejor métrica y esconder las otras.
- ❌ Usar accuracy en producción cuando en realidad te importa precision/recall.
