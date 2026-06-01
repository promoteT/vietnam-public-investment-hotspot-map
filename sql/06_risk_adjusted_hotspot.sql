-- 06_risk_adjusted_hotspot.sql
-- Combines infrastructure, demand, economic pull, and risk into a final normalized hotspot score.

DELETE FROM final_scores;

INSERT INTO final_scores (
    province_id,
    year,
    infrastructure_momentum_score,
    demand_conversion_score,
    economic_pull_score,
    risk_penalty,
    final_hotspot_score,
    hotspot_archetype,
    strategic_recommendation
)
WITH raw_scores AS (
    SELECT
        p.province_id,
        d.year,
        i.infrastructure_momentum_score,
        d.demand_conversion_score,
        e.economic_pull_score,
        r.risk_penalty,
        0.45 * i.infrastructure_momentum_score
        + 0.35 * d.demand_conversion_score
        + 0.20 * e.economic_pull_score
        - r.risk_penalty AS raw_hotspot_score
    FROM provinces p
    JOIN v_infrastructure_momentum i ON i.province_id = p.province_id
    JOIN v_demand_conversion d ON d.province_id = p.province_id
    JOIN v_economic_pull e ON e.province_id = p.province_id AND e.year = d.year
    JOIN v_risk_penalty r ON r.province_id = p.province_id AND r.year = d.year
),
normalized AS (
    SELECT
        *,
        100.0
        * (raw_hotspot_score - MIN(raw_hotspot_score) OVER ())
        / NULLIF(MAX(raw_hotspot_score) OVER () - MIN(raw_hotspot_score) OVER (), 0) AS normalized_hotspot_score
    FROM raw_scores
)
SELECT
    province_id,
    year,
    infrastructure_momentum_score,
    demand_conversion_score,
    economic_pull_score,
    risk_penalty,
    ROUND(
        CASE
            WHEN normalized_hotspot_score < 0 THEN 0
            WHEN normalized_hotspot_score > 100 THEN 100
            ELSE normalized_hotspot_score
        END,
        1
    ) AS final_hotspot_score,
    'Unclassified' AS hotspot_archetype,
    'Pending recommendation' AS strategic_recommendation
FROM normalized;

SELECT
    RANK() OVER (ORDER BY f.final_hotspot_score DESC) AS rank,
    p.province_name,
    p.region,
    f.infrastructure_momentum_score,
    f.demand_conversion_score,
    f.economic_pull_score,
    f.risk_penalty,
    f.final_hotspot_score
FROM final_scores f
JOIN provinces p ON p.province_id = f.province_id
ORDER BY rank;
