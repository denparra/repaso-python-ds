# Unidad 1 · Repaso de Python para análisis de datos

> **Bienvenido a la primera unidad de Machine Learning para la Ciencia de Datos.** Si estás aquí, es porque ya comprendes que los datos son el activo más valioso de la era moderna. Sin embargo, los datos por sí solos son solo ruido. Para transformarlos en señales, predicciones y decisiones, necesitamos una herramienta poderosa, versátil y legible. En el ecosistema de la ciencia de datos, esa herramienta es **Python**.
>
> Antes de sumergirnos en algoritmos complejos de Machine Learning o arquitecturas de datos distribuidas con DuckDB y Polars, debemos asegurarnos de que los cimientos sean sólidos. Esta unidad no es solo un repaso sintáctico; es una reconexión con el lenguaje que servirá como el "pegamento" de todo nuestro flujo de trabajo.

---

## Tabla de contenidos

1. [¿Por qué Python para Data Science?](#1-por-qué-python-para-data-science)
2. [Variables y tipos de datos básicos](#2-variables-y-tipos-de-datos-básicos)
3. [Listas, diccionarios, tuplas y sets: Organizando la información](#3-listas-diccionarios-tuplas-y-sets-organizando-la-información)
4. [Condicionales, bucles y funciones: El flujo del análisis](#4-condicionales-bucles-y-funciones-el-flujo-del-análisis)
5. [Errores comunes y mejores prácticas](#5-errores-comunes-y-mejores-prácticas)
6. [Síntesis y conexión](#síntesis-y-conexión)
7. [Ejercicio práctico](#ejercicio-práctico)

---

## 1. ¿Por qué Python para Data Science?

*Un científico de datos interactuando con un gran volumen de datos en una pantalla de computadora, con iconos de Python y librerías populares flotando alrededor.*

Imagínate que trabajas en el equipo de analítica de una empresa de retail como Walmart. Tienes millones de registros de transacciones diarias. Si intentas procesar esto manualmente o con herramientas de oficina tradicionales, te enfrentarás a límites de memoria y falta de reproducibilidad.

Python se ha convertido en el estándar de la industria no solo por ser un lenguaje de **propósito general**, sino por su **ecosistema**. La mayoría de las innovaciones en IA y ML (como Scikit-Learn, que usaremos en este curso) se desarrollan primero para Python. En esta unidad, retomaremos el impulso revisando los componentes esenciales que utilizaremos para manipular esos millones de registros.

---

## 2. Variables y tipos de datos básicos

En Python, una **variable** es un nombre que apunta a un valor almacenado en la memoria. A diferencia de lenguajes como C++ o Java, Python es de **tipado dinámico**, lo que significa que no necesitas declarar explícitamente si una variable es un número o un texto; el intérprete lo deduce por ti.

### Los tipos fundamentales

Para el análisis de datos, nos enfocamos principalmente en cuatro tipos:

| Tipo | Descripción | Ejemplo |
|------|-------------|---------|
| **Enteros (`int`)** | Números sin decimales. | Conteo de productos vendidos: `stock = 500` |
| **Flotantes (`float`)** | Números con decimales. Cruciales para métricas y probabilidades. | Precio de un producto: `precio = 19.99`, o la precisión de un modelo. |
| **Cadenas de texto (`str`)** | Texto encerrado en comillas. | Nombres de categorías o IDs de clientes: `categoria = "Electrónica"` |
| **Booleanos (`bool`)** | Valores de verdad: `True` o `False`. Fundamentales para filtrar datos. | `es_cliente_premium = True` |

### Ejemplo en contexto

Si estuvieras analizando datos de una plataforma de streaming, podrías tener:

```python
usuario_id = 4502          # int
nombre_plan = "Premium"    # str
costo_mensual = 12.5       # float
cuenta_activa = True       # bool
```

---

## 3. Listas, diccionarios, tuplas y sets: Organizando la información

*Representación visual de diferentes estructuras de datos de Python (lista, diccionario, tupla, set) como contenedores organizados.*

Como analista, rara vez trabajarás con un solo dato. Necesitas **contenedores**. Python ofrece estructuras nativas poderosas que son la base de lo que luego veremos en librerías más avanzadas.

### 3.1 Listas: Colecciones ordenadas y mutables

Las listas son ideales para almacenar secuencias de elementos del mismo tipo, como una serie de precios de cierre de una acción durante una semana.

```python
precios = [150.2, 151.0, 149.5, 152.3, 153.0]
```

> **Dato clave:** Las listas se indexan desde `0`. `precios[0]` devuelve `150.2`.

### 3.2 Diccionarios: El formato de los datos estructurados

Un diccionario almacena pares de **clave-valor**. Son la base de los archivos JSON y son fundamentales para representar registros individuales de una base de datos.

```python
cliente = {
    "id": 101,
    "nombre": "Ana García",
    "compras": [15.5, 20.0, 45.3]
}
```

> **Aplicación real:** Cuando consultes una base de datos con SQLAlchemy (que veremos más adelante), a menudo recibirás los resultados con una estructura similar a un diccionario.

### 3.3 Tuplas: Inmutabilidad por seguridad

Las tuplas son como las listas, pero **no se pueden cambiar** una vez creadas. Se usan mucho para coordenadas geográficas o dimensiones de una matriz que no deben alterarse accidentalmente.

```python
posicion = (10.450, -66.900)
```

### 3.4 Sets (Conjuntos): Unicidad ante todo

Un **set** almacena elementos únicos. Si tienes una lista de categorías con duplicados y quieres saber cuáles son las categorías únicas, un set es tu mejor amigo.

```python
categorias_sucias = ["Ropa", "Hogar", "Ropa", "Juguetes", "Hogar"]
categorias_unicas = set(categorias_sucias)
# Resultado: {'Ropa', 'Hogar', 'Juguetes'}
```

---

## 4. Condicionales, bucles y funciones: El flujo del análisis

Aquí es donde pasamos de **almacenar** a **procesar**.

### 4.1 Condicionales (`if`, `elif`, `else`)

Los usamos para tomar decisiones lógicas. En Data Science, esto se traduce en etiquetar datos o filtrar anomalías.

```python
score_metrica = 0.85
if score_metrica > 0.9:
    print("Modelo excelente")
elif score_metrica > 0.7:
    print("Modelo aceptable")
else:
    print("Reentrenar modelo")
```

### 4.2 Bucles (`for`)

El bucle `for` es nuestro **caballo de batalla** para iterar sobre colecciones. Imagina que quieres aplicar un descuento a una lista de precios.

```python
precios = [100, 200, 300]
precios_con_descuento = []
for p in precios:
    nuevo_precio = p * 0.9  # 10% de descuento
    precios_con_descuento.append(nuevo_precio)
```

### 4.3 Funciones: Reutilización y modularidad

Una función es un bloque de código diseñado para realizar una tarea específica. En el flujo de ML, creamos funciones para limpiar datos, entrenar modelos o generar reportes.

> **Error común de principiante:** Intentar escribir todo el análisis en un solo bloque gigante de código. Las funciones permiten que tu código sea *testeable* y fácil de leer.

```python
def calcular_promedio(lista_numeros):
    """Calcula el promedio de una lista de números."""
    if not lista_numeros:
        return 0
    return sum(lista_numeros) / len(lista_numeros)

ventas_mensuales = [1200, 1500, 1100, 1900]
print(f"El promedio de ventas es: {calcular_promedio(ventas_mensuales)}")
```

---

## 5. Errores comunes y mejores prácticas

A medida que retomas el ritmo con Python, evita estas trampas frecuentes:

- **Confundir asignación con comparación:**
  - `x = 10` → asigna el valor `10` a `x`.
  - `x == 10` → pregunta si `x` es igual a `10`.
  - Usar `=` dentro de un `if` es un error de sintaxis clásico.

- **No usar nombres descriptivos:** Evita variables como `x`, `y`, `df1`. Prefiere `ingresos_anuales`, `clientes_activos` o `modelo_regresion`. El código se lee muchas más veces de las que se escribe.

- **Intentar "reinventar la rueda" con bucles:** En unidades posteriores veremos que librerías como Polars o Pandas permiten hacer operaciones sobre listas enteras sin necesidad de escribir un bucle `for` manual. A esto se le llama **vectorización**. Sin embargo, entender el bucle `for` es vital para tareas de automatización donde no hay estructuras tabulares.

---

## Síntesis y conexión

En esta unidad hemos recordado cómo Python maneja la información básica y el flujo lógico. Estos elementos son los **átomos** de cualquier proyecto de Ciencia de Datos.

- Las **variables** guardan nuestros datos.
- Las **estructuras** (listas, dicts) los organizan.
- Los **bucles y funciones** nos permiten transformar esos datos de forma sistemática.

En la siguiente unidad, daremos un paso hacia la **persistencia de datos: SQL**. Aprenderemos cómo extraer estos datos de bases de datos relacionales para luego procesarlos con el Python que acabamos de repasar. ¡Prepárate para conectar los puntos!

---

## Ejercicio práctico

> **Opcional**

### Propósito del ejercicio

Esta práctica tiene como objetivo consolidar tu habilidad para manipular datos básicos en Python, una destreza fundamental antes de entrar en librerías de alto nivel como Pandas o Scikit-Learn.

### Instrucciones paso a paso

#### Configuración del entorno

1. Crea un nuevo repositorio en tu cuenta de GitHub (ej. `repaso-python-ds`).
2. Crea un archivo llamado `practica_python.ipynb` o `analisis_basico.py`.

#### Tarea 1: Definición de variables

- Define una variable para el nombre de un producto (`string`), su precio (`float`), la cantidad en stock (`int`) y si tiene descuento disponible (`bool`).
- Imprime una frase usando `f-strings` que resuma el producto.

#### Tarea 2: Lógica de negocio (bucle + condicional)

- Crea una lista llamada `precios` con al menos 5 valores numéricos.
- Itera sobre la lista y, usando un condicional, imprime si cada precio es **"Caro"** (mayor a 100) o **"Económico"** (menor o igual a 100).

#### Tarea 3: Estructura de datos compleja

- Crea un diccionario llamado `almacen` donde las llaves sean nombres de productos y los valores sean su cantidad en stock.
- Agrega un nuevo producto al diccionario.
- Consulta el stock de un producto específico e imprímelo.

#### Tarea 4: Modularización con funciones

- Escribe una función llamada `resumen_estadistico` que reciba una lista de números.
- La función debe devolver un diccionario que contenga: la **suma total**, el **promedio** y la **cantidad de elementos**.
- Llama a la función con una lista de ejemplo e imprime el resultado.

### Criterios de aceptación

- El código debe ejecutarse sin errores.
- Uso correcto de tipos de datos y estructuras (listas para secuencias, diccionarios para registros).
- Presencia de comentarios breves que expliquen qué hace cada bloque de código.
- El repositorio debe incluir un archivo `README.md` básico explicando de qué trata la práctica.

### Errores comunes a evitar

- **Olvidar los dos puntos (`:`):** Recuerda que al final de `if`, `for` y `def` siempre van dos puntos.
- **Indentación:** Python es sensible a los espacios. Asegúrate de que el cuerpo de tus funciones y bucles esté correctamente indentado.
