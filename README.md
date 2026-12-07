# TheLook E-commerce Analysis

## 1. Descripción del proyecto

Proyecto de análisis de datos de comercio electrónico desarrollado con SQL y Google BigQuery, utilizando el conjunto de datos público TheLook E-commerce.

El proyecto está enfocado en comprender el comportamiento de compra de los clientes, identificar mercados con mayor actividad comercial, detectar oportunidades de activación de usuarios y mejorar la calidad de los datos utilizados en los análisis.

Forma parte de mi proceso de formación autónoma como analista de datos, aplicando conocimientos técnicos a preguntas y necesidades de negocio.

## 2. Objetivos

- Analizar el comportamiento de compra de los clientes.
- Segmentar clientes según su frecuencia de compra.
- Identificar los países con mayor actividad comercial.
- Diferenciar la cantidad de pedidos de la cantidad de compradores únicos.
- Construir indicadores comerciales mediante SQL.
- Identificar usuarios registrados que nunca han realizado un pedido.
- Detectar y corregir inconsistencias en los datos.
- Interpretar resultados desde una perspectiva de negocio.

## 3. Herramientas utilizadas

| Herramienta | Aplicación |
|---|---|
| SQL (GoogleSQL) | Consultas, transformación y análisis de datos |
| Google BigQuery | Procesamiento y ejecución de consultas |
| Google Cloud | Plataforma de análisis de datos |
| GitHub | Documentación y control de versiones |

## 4. Fuente de datos

Se utiliza el conjunto de datos público `thelook_ecommerce`, disponible en Google BigQuery.

TheLook E-commerce representa una empresa ficticia de comercio electrónico y contiene datos simulados de clientes, pedidos, productos, inventarios y actividad comercial.

### Tablas utilizadas

| Tabla | Descripción |
|---|---|
| `bigquery-public-data.thelook_ecommerce.users` | Información de los usuarios registrados |
| `bigquery-public-data.thelook_ecommerce.orders` | Información de los pedidos realizados |

### Relación entre tablas

Las tablas se relacionan mediante los campos:

- `users.id`: identificador del usuario.
- `orders.user_id`: identificador del usuario asociado al pedido.

Esta relación permite integrar información de los clientes con su actividad comercial.

## 5. Preguntas de negocio

### Segmentación y comportamiento de clientes

1. ¿Cómo se distribuyen los clientes según su cantidad de pedidos completados?
2. ¿Qué porcentaje de compradores pertenece a los segmentos ocasional, recurrente y frecuente?
3. ¿Existen oportunidades para incentivar nuevas compras entre los clientes ocasionales?

### Actividad comercial por país

4. ¿Qué países concentran la mayor cantidad de pedidos completados?
5. ¿Cuántos compradores únicos existen en cada mercado?
6. ¿Cuántos pedidos completados realiza, en promedio, cada comprador según su país?

### Calidad de datos

7. ¿Existen inconsistencias en los nombres de países que puedan afectar los resultados comerciales?

### Activación de usuarios

8. ¿Cuántos usuarios registrados nunca han realizado un pedido en cada país?
9. ¿Qué porcentaje de los usuarios registrados representa este grupo?
10. ¿Qué mercados podrían presentar oportunidades para desarrollar estrategias orientadas a conseguir la primera compra?

## 6. Metodología

El proyecto se desarrolló de manera progresiva:

1. Exploración de las tablas y sus variables.
2. Identificación de las relaciones entre usuarios y pedidos.
3. Filtrado de pedidos según su estado.
4. Construcción de métricas mediante funciones de agregación.
5. Segmentación de clientes mediante condiciones.
6. Integración de tablas mediante INNER JOIN y LEFT JOIN.
7. Identificación de compradores únicos.
8. Detección y estandarización de nombres de países.
9. Construcción de indicadores porcentuales.
10. Ejecución, revisión e interpretación de los resultados.

## 7. Estructura del repositorio

| Archivo | Descripción |
|---|---|
| [01_segmentacion_clientes.sql](01_segmentacion_clientes.sql) | Segmentación de compradores y distribución porcentual |
| [02_pedidos_por_pais.sql](02_pedidos_por_pais.sql) | Indicadores comerciales y comportamiento de compra por país |
| [03_calidad_datos.sql](03_calidad_datos.sql) | Identificación y estandarización de nombres de países |
| [04_usuarios_sin_pedidos.sql](04_usuarios_sin_pedidos.sql) | Análisis de usuarios registrados sin pedidos |
| README.md | Documentación, metodología, resultados y conclusiones |

## 8. Análisis desarrollados

### 8.1. Segmentación de clientes

**Archivo:** `01_segmentacion_clientes.sql`

Se clasifican los clientes según su cantidad de pedidos completados.

| Segmento | Criterio |
|---|---|
| Ocasional | 1 pedido completado |
| Recurrente | 2 pedidos completados |
| Frecuente | 3 o más pedidos completados |

La consulta utiliza una CTE para construir la segmentación y una función de ventana para calcular el porcentaje correspondiente a cada categoría.

#### Resultados de una ejecución del 7 de diciembre de 2026

| Segmento | Total clientes | Porcentaje |
|---|---:|---:|
| Ocasional | 24.259 | 87,98 % |
| Recurrente | 2.955 | 10,72 % |
| Frecuente | 359 | 1,30 % |
| **Total** | **27.573** | **100 %** |

#### Hallazgos

- La mayoría de los compradores pertenece al segmento ocasional.
- Los segmentos recurrente y frecuente representan conjuntamente el 12,02 % de los compradores.
- Existe una oportunidad potencial para estudiar estrategias que incentiven nuevas compras.

#### Valor para el negocio

Esta segmentación puede servir como punto de partida para diseñar campañas diferenciadas, estrategias de recompra y programas de fidelización.

La clasificación se basa exclusivamente en la cantidad de pedidos completados y no constituye una medición integral de la fidelidad del cliente.

### 8.2. Pedidos y compradores por país

**Archivo:** `02_pedidos_por_pais.sql`

Se integran las tablas de usuarios y pedidos mediante INNER JOIN para construir indicadores comerciales por país.

#### Indicadores

| Indicador | Descripción |
|---|---|
| `total_pedidos` | Cantidad de pedidos completados |
| `total_clientes` | Cantidad de compradores únicos con pedidos completados |
| `promedio_pedidos_cliente` | Pedidos completados divididos entre compradores únicos |

#### Hallazgos durante el análisis

- China, Estados Unidos y Brasil se identificaron como los mercados con mayor cantidad de pedidos completados.
- La cantidad de pedidos puede ser superior a la cantidad de compradores únicos, debido a que un cliente puede realizar varios pedidos.
- Un mercado con mayor volumen de pedidos no necesariamente presenta una mayor frecuencia promedio de compra.
- La estandarización de nombres de países permite evitar agrupaciones duplicadas.

#### Valor para el negocio

Estos indicadores pueden apoyar la identificación de mercados prioritarios, la planificación comercial y la comparación del comportamiento de compra entre países.

Una mayor cantidad de pedidos no implica necesariamente mayores ingresos o rentabilidad.

### 8.3. Calidad y estandarización de datos

**Archivo:** `03_calidad_datos.sql`

Durante la exploración se identificó una inconsistencia en los nombres de países.

| Valor original | Valor estandarizado |
|---|---|
| España | Spain |
| Spain | Spain |

Aunque ambos valores representan el mismo país, SQL los interpreta como categorías diferentes.

Se implementó una condición CASE WHEN para unificar estos valores y conservar los demás nombres originales.

#### Resultados

- Se identificaron 15 valores distintos de país antes de la estandarización.
- La unificación de España y Spain permite obtener 14 categorías geográficas.
- La transformación se incorporó a las consultas de análisis por país.
- No se modificaron los datos originales.

#### Valor para el negocio

La estandarización evita la fragmentación de indicadores comerciales y mejora la consistencia de los resultados utilizados para apoyar decisiones.

Este procedimiento demuestra la importancia de revisar la calidad de los datos antes de interpretar los indicadores.

### 8.4. Usuarios registrados sin pedidos

**Archivo:** `04_usuarios_sin_pedidos.sql`

Se utiliza LEFT JOIN para conservar todos los usuarios registrados, incluyendo aquellos que no tienen pedidos asociados.

Mediante IS NULL, CASE WHEN y COUNT(DISTINCT) se identifica y contabiliza este grupo de usuarios.

#### Indicadores

| Indicador | Descripción |
|---|---|
| `total_usuarios` | Cantidad de usuarios registrados |
| `usuarios_sin_pedidos` | Usuarios sin ningún pedido asociado |
| `porcentaje_sin_pedidos` | Proporción de usuarios sin pedidos respecto al total de registrados |

Fórmula:

    Porcentaje sin pedidos = (Usuarios sin pedidos / Total usuarios) × 100

#### Hallazgos durante el análisis

- China presentó la mayor cantidad absoluta de usuarios sin pedidos.
- La cantidad absoluta de usuarios sin pedidos debe interpretarse junto con el tamaño de cada mercado.
- El indicador porcentual permite realizar comparaciones proporcionales entre países.
- Los países con pocos usuarios registrados requieren especial precaución al interpretar sus porcentajes.

#### Ejemplo de validación de calidad de datos

Durante una ejecución de las consultas se obtuvieron los siguientes resultados:

| Indicador de España | Antes de estandarizar | Después de estandarizar |
|---|---:|---:|
| Usuarios registrados bajo el valor Spain | 3.977 | 3.978 |
| Usuarios sin pedidos | 770 | 771 |
| Porcentaje sin pedidos | 19,36 % | 19,38 % |

La incorporación del registro identificado como España permitió consolidar correctamente los indicadores de este mercado.

#### Valor para el negocio

Este análisis puede ayudar a identificar oportunidades de activación comercial, diseñar campañas de primera compra y priorizar mercados para estudiar las causas de la ausencia de pedidos.

Los usuarios sin pedidos no deben confundirse con los usuarios que han realizado pedidos cancelados, devueltos o pendientes.

## 9. Conocimientos de SQL aplicados

### Fundamentos

- SELECT y FROM.
- WHERE y operadores de comparación.
- AS y alias.
- GROUP BY y ORDER BY.
- LIMIT.
- COUNT y funciones de agregación.
- ROUND y operaciones aritméticas.

### SQL intermedio

- HAVING.
- CASE WHEN.
- DISTINCT.
- COUNT(DISTINCT).
- Subconsultas.
- CTE (Common Table Expressions).
- Funciones de ventana mediante OVER().
- INNER JOIN.
- LEFT JOIN.
- IS NULL.
- Agregaciones condicionales.
- Cálculo de indicadores porcentuales.
- Limpieza y estandarización de datos.

Algunos de estos conceptos se practicaron durante las consultas exploratorias y las etapas intermedias del proyecto. Los archivos SQL del repositorio contienen las versiones finales de los análisis.

## 10. Validación de resultados

Las cuatro consultas finales fueron ejecutadas en Google BigQuery.

| Consulta | Filas obtenidas en la validación |
|---|---:|
| Segmentación de clientes | 3 |
| Pedidos por país | 13 |
| Calidad de datos | 15 |
| Usuarios sin pedidos | 14 |

Durante el desarrollo se realizaron comprobaciones de:

- Coherencia entre pedidos y compradores únicos.
- Distribución porcentual de los segmentos de clientes.
- Identificación de valores nulos.
- Consistencia de los indicadores antes y después de la estandarización.
- Cantidad de categorías geográficas obtenidas.

## 11. Reproducción del análisis

1. Acceder a Google BigQuery desde Google Cloud.
2. Abrir el editor de consultas SQL.
3. Copiar el contenido de cualquiera de los archivos SQL del repositorio.
4. Revisar la estimación de datos procesados.
5. Ejecutar la consulta.
6. Interpretar los resultados obtenidos.

Las consultas utilizan directamente las tablas públicas de BigQuery y no requieren cargar archivos de datos adicionales.

## 12. Limitaciones

- El conjunto de datos corresponde a una empresa ficticia y contiene información simulada.
- La fuente pública puede actualizarse, por lo que los resultados pueden variar entre ejecuciones.
- Las cifras presentadas corresponden a ejecuciones realizadas durante el desarrollo del proyecto y no constituyen una captura inmutable de la fuente.
- La segmentación utiliza la cantidad de pedidos completados, sin considerar su valor monetario ni la antigüedad de las compras.
- El análisis no incluye indicadores de ingresos, costos o rentabilidad.
- Los porcentajes de países con pocos usuarios deben interpretarse con precaución.
- Los resultados permiten identificar oportunidades potenciales, pero no establecer relaciones causales.
- No se aplica un período temporal específico a las consultas.

## 13. Conclusiones

El proyecto permitió aplicar SQL a diferentes necesidades de análisis comercial, desde la segmentación de compradores hasta la identificación de usuarios sin pedidos y la estandarización de datos geográficos.

Los resultados muestran la importancia de diferenciar pedidos, compradores únicos y usuarios registrados, así como de utilizar indicadores porcentuales para comparar mercados de diferentes tamaños.

También se evidenció que la calidad de los datos es fundamental para construir indicadores consistentes y evitar interpretaciones incorrectas.

Este proyecto representa un avance en mi formación como analista de datos, integrando conocimientos técnicos de SQL y Google BigQuery con la interpretación de información desde una perspectiva de negocio.

## 14. Posibles mejoras futuras

- Análisis de ingresos y rentabilidad por mercado.
- Segmentación RFM (Recency, Frequency, Monetary).
- Análisis temporal del comportamiento de compra.
- Análisis de productos y categorías.
- Construcción de dashboards.
- Integración de Python para análisis exploratorio y visualización.

## 15. Autor

**Santiago Barrera**

Tecnólogo Industrial | Data Analyst en formación

SQL · Google BigQuery · Python (en formación)

- [GitHub](https://github.com/Santiagobc53)
- [LinkedIn](https://www.linkedin.com/in/santiagobc53)
