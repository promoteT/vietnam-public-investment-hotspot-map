-- 04_infrastructure_momentum.sql
-- Scores infrastructure projects by status, type, and strategic importance.

DROP VIEW IF EXISTS v_infrastructure_momentum;

CREATE VIEW v_infrastructure_momentum AS
WITH project_scores AS (
    SELECT
        province_id,
        strategic_importance_score
        * CASE
            WHEN status = 'Completed' THEN 1.0
            WHEN status = 'Under construction' THEN 0.8
            WHEN status = 'Approved' THEN 0.6
            WHEN status = 'Proposed' THEN 0.3
            ELSE 0.1
          END
        * CASE
            WHEN project_type = 'Airport' THEN 1.30
            WHEN project_type = 'Expressway' THEN 1.25
            WHEN project_type = 'Ring road' THEN 1.20
            WHEN project_type = 'Port' THEN 1.20
            WHEN project_type = 'Metro' THEN 1.15
            WHEN project_type = 'Railway' THEN 1.15
            WHEN project_type = 'Bridge' THEN 1.10
            WHEN project_type = 'Industrial connectivity' THEN 1.10
            ELSE 1.00
          END AS weighted_project_score
    FROM v_clean_projects
),
province_scores AS (
    SELECT
        province_id,
        SUM(weighted_project_score) AS raw_infrastructure_score
    FROM project_scores
    GROUP BY province_id
),
normalized AS (
    SELECT
        province_id,
        raw_infrastructure_score,
        100.0
        * (raw_infrastructure_score - MIN(raw_infrastructure_score) OVER ())
        / NULLIF(MAX(raw_infrastructure_score) OVER () - MIN(raw_infrastructure_score) OVER (), 0) AS infrastructure_momentum_score
    FROM province_scores
)
SELECT
    province_id,
    ROUND(raw_infrastructure_score, 2) AS raw_infrastructure_score,
    ROUND(infrastructure_momentum_score, 1) AS infrastructure_momentum_score
FROM normalized;

SELECT
    p.province_name,
    p.region,
    v.raw_infrastructure_score,
    v.infrastructure_momentum_score
FROM v_infrastructure_momentum v
JOIN provinces p ON p.province_id = v.province_id
ORDER BY v.infrastructure_momentum_score DESC;
