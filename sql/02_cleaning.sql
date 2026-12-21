-- 1. Prueba: limpiar Total Budget
SELECT
    "Total Budget",
    REPLACE(REPLACE("Total Budget", '$', ''), ',', '')::numeric AS total_budget
FROM capital_projects_dashboard
WHERE "Reporting Period" = 202605
LIMIT 10;

-- Ver cómo viene la fecha
SELECT "Forecast Completion"
FROM capital_projects_dashboard
WHERE "Reporting Period" = 202605
  AND "Forecast Completion" IS NOT NULL
LIMIT 10;


-- 2. Prueba: convertir Forecast Completion a fecha
SELECT
    "Forecast Completion",
    TO_DATE("Forecast Completion", 'MM/DD/YYYY') AS forecast_completion
FROM capital_projects_dashboard
WHERE "Reporting Period" = 202605
  AND "Forecast Completion" IS NOT NULL
LIMIT 10;

-- 3. Vista limpia del último snapshot
CREATE VIEW projects_latest AS
SELECT
    "PID",
    "FMS ID",
    "Managing Agency",
    "Current Phase",
    "Borough",
    REPLACE(REPLACE("Total Budget", '$', ''), ',', '')::numeric  AS total_budget,
    REPLACE(REPLACE("Spend to Date", '$', ''), ',', '')::numeric AS spend_to_date,
    TO_DATE("Forecast Completion", 'MM/DD/YYYY')                AS forecast_completion
FROM capital_projects_dashboard
WHERE "Reporting Period" = 202605;

-- 4. Probar la vista
SELECT * FROM projects_latest LIMIT 10;

-- 5. Chequeo: que convierta todas las filas
SELECT COUNT(*) AS filas, SUM(total_budget) AS presupuesto_total
FROM projects_latest;