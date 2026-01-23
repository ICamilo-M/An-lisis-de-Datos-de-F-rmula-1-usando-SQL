-- ==========================================================
--  Proyecto SQL - Fórmula 1
--  Cumple con: Consultas Básicas, Subconsultas, Agregaciones,
--              Desafíos Analíticos y retroalimentación del docente
-- ==========================================================

-- Selección de la base de datos
USE formla__1;

-- ==========================================================
-- 1. Exploración inicial de la base de datos
-- ==========================================================

-- Contar cuántos registros hay en cada tabla
SELECT COUNT(*) AS total_escuderias FROM escuderias;
SELECT COUNT(*) AS total_pilotos FROM pilotos;
SELECT COUNT(*) AS total_estadisticas FROM estadisticas_gp;

-- Visualizar estructura de las tablas (campos y tipos de datos)
DESCRIBE escuderias;
DESCRIBE pilotos;
DESCRIBE estadisticas_gp;

-- ==========================================================
-- Consultas Básicas (1–4)
-- ==========================================================

-- 1. Listar los nombres de todas las escuderías y sus pilotos
SELECT e.nombre AS escuderia, p.nombre AS piloto
FROM escuderias e
JOIN pilotos p ON e.id_escuderia = p.id_escuderia
ORDER BY e.nombre, p.nombre;

-- 2. Pilotos que hayan terminado en primer lugar al menos una vez
SELECT DISTINCT p.nombre
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final = 1
ORDER BY p.nombre;

-- 3. Pilotos con más de 50 puntos en la temporada
SELECT p.nombre, SUM(e.puntos) AS total_puntos
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
GROUP BY p.id_piloto
HAVING total_puntos > 50
ORDER BY total_puntos DESC;

-- 4. Total de puntos por escudería
SELECT esc.nombre AS escuderia, SUM(e.puntos) AS total_puntos
FROM escuderias esc
JOIN pilotos p ON esc.id_escuderia = p.id_escuderia
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
GROUP BY esc.id_escuderia
ORDER BY total_puntos DESC;

-- ==========================================================
-- Subconsultas y Agregaciones (5–10)
-- ==========================================================

-- 5. Piloto con más primeros lugares
SELECT p.nombre, COUNT(*) AS primeros_lugares
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final = 1
GROUP BY p.id_piloto
ORDER BY primeros_lugares DESC
LIMIT 1;

-- 6. Piloto con la vuelta más rápida en la temporada
SELECT p.nombre, e.vuelta_rapida
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.vuelta_rapida <> '00:00:00'
ORDER BY e.vuelta_rapida ASC
LIMIT 1;

-- 7. Piloto con más puntos por cada Gran Premio
SELECT e1.nombre_gp, p.nombre, e1.puntos
FROM estadisticas_gp e1
JOIN pilotos p ON e1.id_piloto = p.id_piloto
WHERE e1.puntos = (
    SELECT MAX(e2.puntos)
    FROM estadisticas_gp e2
    WHERE e2.nombre_gp = e1.nombre_gp
)
ORDER BY e1.nombre_gp;

-- 8. Escudería con mayor número de podios (puestos 1 a 3)
SELECT esc.nombre, COUNT(*) AS podios
FROM escuderias esc
JOIN pilotos p ON esc.id_escuderia = p.id_escuderia
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final BETWEEN 1 AND 3
GROUP BY esc.id_escuderia
ORDER BY podios DESC
LIMIT 1;

-- 9. Piloto con peor promedio de posición final
SELECT p.nombre, AVG(e.posicion_final) AS promedio_posicion
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final > 0
GROUP BY p.id_piloto
ORDER BY promedio_posicion DESC
LIMIT 1;

-- 10. Pilotos cuya mejor vuelta rápida es menor al promedio general
SELECT p.nombre, MIN(e.vuelta_rapida) AS mejor_vuelta
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.vuelta_rapida <> '00:00:00'
GROUP BY p.id_piloto
HAVING mejor_vuelta < (
    SELECT SEC_TO_TIME(AVG(TIME_TO_SEC(vuelta_rapida)))
    FROM estadisticas_gp
    WHERE vuelta_rapida <> '00:00:00'
)
ORDER BY mejor_vuelta ASC;

-- ==========================================================
-- Desafíos Analíticos (DA1–DA3)
-- ==========================================================

-- DA1. Correlación entre posición de salida y posición final
SELECT 
  (COUNT(*)*SUM(posicion_salida*posicion_final) - SUM(posicion_salida)*SUM(posicion_final)) /
  (SQRT((COUNT(*)*SUM(POW(posicion_salida,2)) - POW(SUM(posicion_salida),2)) *
        (COUNT(*)*SUM(POW(posicion_final,2)) - POW(SUM(posicion_final),2)))) AS correlacion
FROM estadisticas_gp
WHERE posicion_final > 0;

-- DA2. Promedio de mejora por piloto (posición salida vs final)
SELECT p.nombre,
       AVG(e.posicion_salida - e.posicion_final) AS mejora_promedio,
       COUNT(*) AS gp_terminados
FROM pilotos p
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final > 0
GROUP BY p.id_piloto
ORDER BY mejora_promedio DESC;

-- DA3. Escudería con mayor mejora promedio
SELECT esc.nombre,
       AVG(e.posicion_salida - e.posicion_final) AS mejora_promedio
FROM escuderias esc
JOIN pilotos p ON esc.id_escuderia = p.id_escuderia
JOIN estadisticas_gp e ON p.id_piloto = e.id_piloto
WHERE e.posicion_final > 0
GROUP BY esc.id_escuderia
ORDER BY mejora_promedio DESC
LIMIT 1;

-- ==========================================================
-- Fin del script
-- ==========================================================

