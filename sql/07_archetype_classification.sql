-- 07_archetype_classification.sql
-- Classifies each province into one prioritized strategic archetype.

UPDATE final_scores AS f
SET hotspot_archetype =
    CASE
        WHEN f.final_hotspot_score >= 75
             AND f.risk_penalty < 25
             AND f.demand_conversion_score >= 65
            THEN 'High-conviction hotspot'
        WHEN f.infrastructure_momentum_score >= 75
             AND f.demand_conversion_score < 65
            THEN 'Infrastructure-led but demand-uncertain'
        WHEN f.demand_conversion_score >= 75
             AND f.infrastructure_momentum_score < 65
            THEN 'Demand-led organic growth market'
        WHEN f.final_hotspot_score >= 65
             AND f.risk_penalty >= 25
            THEN 'High-upside but high-risk hotspot'
        WHEN f.economic_pull_score >= 75
             AND f.infrastructure_momentum_score >= 65
            THEN 'Industrial/logistics-led hotspot'
        WHEN f.demand_conversion_score >= 70
             AND r.affordability_stress_score >= 70
            THEN 'Mature but affordability-constrained market'
        ELSE 'Watchlist market'
    END
FROM real_estate_market r
WHERE r.province_id = f.province_id
  AND r.year = f.year;

SELECT
    p.province_name,
    p.region,
    f.hotspot_archetype,
    f.final_hotspot_score,
    f.risk_penalty
FROM final_scores f
JOIN provinces p ON p.province_id = f.province_id
ORDER BY f.final_hotspot_score DESC;
