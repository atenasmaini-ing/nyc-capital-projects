-- 1. Total de filas, FMS ID y PID distintos
SELECT
    COUNT(*)                AS total_filas,
    COUNT(DISTINCT "FMS ID")     AS fms_id_distintos,
    COUNT(DISTINCT "PID")     AS pid_distintos
FROM capital_projects_dashboard;

-- 2. Filas por Reporting Period.
SELECT
    "Reporting Period",
    COUNT(*) AS filas
FROM capital_projects_dashboard
GROUP BY "Reporting Period"
ORDER BY "Reporting Period";

-- 3. Igual que la 1, pero solo el último reporte
SELECT
    COUNT(*)                  AS total_filas,
    COUNT(DISTINCT "FMS ID")  AS fms_id_distintos,
    COUNT(DISTINCT "PID")     AS pid_distintos
FROM capital_projects_dashboard
WHERE "Reporting Period" =202605;

-- 4. Filas del último reporte sin PID
SELECT
    COUNT(*) AS filas_sin_pid
FROM capital_projects_dashboard
WHERE "Reporting Period" = 202605
  AND "PID" IS NULL;
