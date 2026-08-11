# Plantilla · Problem Statement

> Esta plantilla te guía para definir un proyecto de datos **antes** de escribir código. Completar cada sección fuerza a pensar el problema a fondo.

---

## 1. Contexto de negocio

**¿Cuál es el problema o la oportunidad?** (Máx. 3 oraciones. Sin jerga técnica.)

<!-- Escribí acá -->

---

## 2. Pregunta de negocio

La pregunta en lenguaje del stakeholder (PM, gerente, director).

<!-- Ejemplo: "¿Cuáles son los clientes con mayor probabilidad de cancelar el servicio el próximo mes?" -->

---

## 3. Pregunta de datos

La **misma pregunta** traducida a un problema técnico.

<!-- Ejemplo: "Dado el historial de un cliente (consumo, tickets, pagos), predecir P(cancelación | features) en los próximos 30 días." -->

---

## 4. Tipo de problema

- [ ] Clasificación binaria (sí/no)
- [ ] Clasificación multiclase
- [ ] Regresión (valor continuo)
- [ ] Clustering (segmentación)
- [ ] Detección de anomalías
- [ ] Series de tiempo (forecasting)
- [ ] Sistema de recomendación

---

## 5. Variable objetivo (target)

- **Definición operativa:** <!-- qué significa exactamente "cancelar" -- >
- **Granularidad:** <!-- por cliente, por transacción, por sesión -->
- **Horizonte de predicción:** <!-- 7 días, 30 días, próxima compra -->
- **Frecuencia de actualización:** <!-- diaria, semanal, mensual -->

---

## 6. Features disponibles (o a construir)

| Feature | Fuente | Frecuencia | Disponibilidad histórica |
|---|---|---|---|
| | | | |
| | | | |

---

## 7. Métricas de éxito

**Métricas de modelo:**

- Principal: <!-- ej. F1-score -->
- Secundarias: <!-- ej. precision, recall -->

**Métricas de negocio:**

- KPI de impacto: <!-- ej. reducción del churn en 5% -->

---

## 8. Restricciones y riesgos

- **Técnicas:** <!-- latencia, volumen de datos, privacidad -->
- **De negocio:** <!-- presupuesto, tiempo de entrega, regulación -->
- **Éticas:** <!-- sesgos potenciales, grupos afectados -->

---

## 9. Criterios de éxito / fracaso del proyecto

- **Éxito:** <!-- umbrales medibles -->
- **Fracaso temprano:** <!-- señales de stop -->

---

## 10. Próximos pasos (1 semana)

- [ ] Tarea 1
- [ ] Tarea 2
- [ ] Tarea 3
