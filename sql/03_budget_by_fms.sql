-- 6. Partidas repetidas en el último reporte
SELECT
    "FMS ID",
    COUNT(*)                            AS filas,
    COUNT(DISTINCT total_budget)        AS montos_distintos,
    COUNT(DISTINCT "Managing Agency")   AS agencias
FROM projects_latest
GROUP BY "FMS ID"
HAVING COUNT(DISTINCT total_budget) <> COUNT(DISTINCT "Managing Agency")
ORDER BY filas DESC;

-- 7. Una fila por partida y agencia, para sumar presupuesto sin duplicar
CREATE VIEW budget_by_fms AS
SELECT DISTINCT
    "FMS ID",
    "Managing Agency",
    total_budget,
    spend_to_date
FROM projects_latest;

-- 8. Chequeo de la vista nueva
SELECT COUNT(*) AS filas, SUM(total_budget) AS presupuesto_total
FROM budget_by_fms;

-- 6c. Partidas que aparecen en más de un distrito
SELECT
    "FMS ID",
    COUNT(*)                   AS filas,
    COUNT(DISTINCT "Borough")  AS distritos
FROM projects_latest
GROUP BY "FMS ID"
HAVING COUNT(DISTINCT "Borough") > 1
ORDER BY distritos DESC;

-- 6d. Partidas que aparecen en más de una fase.
SELECT
    "FMS ID",
    COUNT(*)                   AS filas,
    COUNT(DISTINCT "Current Phase")  AS fases
FROM projects_latest
GROUP BY "FMS ID"
HAVING COUNT(DISTINCT "Current Phase") > 1
ORDER BY fases DESC;

-- 9. Agrego el distrito a la vista
CREATE OR REPLACE VIEW budget_by_fms AS
SELECT DISTINCT
    "FMS ID",
    "Managing Agency",
    total_budget,
    spend_to_date,
    "Borough"
FROM projects_latest;


