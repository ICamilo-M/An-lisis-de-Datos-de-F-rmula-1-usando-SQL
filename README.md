# Análisis de Datos de Fórmula 1 usando SQL

## Descripción del proyecto
Este proyecto consiste en el análisis de datos relacionales de la temporada de Fórmula 1 utilizando consultas SQL avanzadas. El objetivo es evaluar el rendimiento de pilotos y escuderías, identificar patrones de desempeño y responder preguntas analíticas relevantes mediante agregaciones, subconsultas y métricas comparativas.

El análisis se enfoca en transformar datos almacenados en una base de datos relacional en información útil para la toma de decisiones, simulando un escenario real de análisis deportivo basado en datos.

---

## Modelo de datos
La base de datos está compuesta por tablas relacionadas que representan:
- Pilotos
- Escuderías
- Grandes Premios
- Resultados de carrera
- Posiciones de salida y llegada
- Vueltas rápidas
- Puntuaciones

El modelo permite analizar el desempeño individual y colectivo a lo largo de la temporada.

---

## Objetivos del análisis
- Analizar el rendimiento de pilotos y escuderías.
- Identificar patrones de consistencia en la obtención de puntos.
- Evaluar la relación entre la posición de salida y la posición final.
- Medir la mejora o pérdida de posiciones durante las carreras.
- Comparar desempeños individuales frente a promedios generales.

---

## Tecnologías utilizadas
- SQL
- Base de datos relacional (PostgreSQL / MySQL / SQLite)
- Consultas con:
  - JOINs
  - Subconsultas
  - Funciones de agregación
  - Filtros complejos
  - Cálculos analíticos

---

## Consultas implementadas

### Consultas básicas
- Listado de escuderías y pilotos.
- Pilotos con victorias en Grandes Premios.
- Pilotos con más de 50 puntos.
- Total de puntos por escudería.

### Subconsultas y agregaciones
- Piloto con más primeros lugares.
- Piloto con la vuelta más rápida de la temporada.
- Piloto con más puntos por Gran Premio.
- Escudería con mayor número de podios.
- Piloto con peor promedio de posición final.
- Comparación de vueltas rápidas frente al promedio general.

### Desafíos analíticos
- Correlación entre posición de salida y posición final.
- Promedio de mejora de posiciones por piloto.
- Escudería con mayor mejora promedio entre inicio y final.

---

## Análisis de resultados
Los resultados evidencian que los pilotos que inician en posiciones delanteras tienen mayor probabilidad de finalizar en los primeros lugares, aunque existen excepciones donde la estrategia y el ritmo de carrera permiten mejoras significativas.

Asimismo, se observa que ciertas escuderías concentran una mayor cantidad de podios, reflejando ventajas técnicas y estratégicas. El análisis de vueltas rápidas permite identificar pilotos con alto potencial competitivo, mientras que el estudio de mejoras de posición destaca la importancia de la estrategia durante la carrera.

---

## Propuestas de mejora
- Incorporar variables externas como condiciones climáticas.
- Registrar causas de abandono.
- Incluir información sobre estrategias de neumáticos.
- Ampliar el modelo para análisis predictivos más avanzados.

---

## Contexto
Proyecto desarrollado en el marco de la Especialización en Ciencia de Datos de la  
Universidad Nacional Abierta y a Distancia (UNAD).

---

## Autor
**Iván Camilo Martínez Pinto**
