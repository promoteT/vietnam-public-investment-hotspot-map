-- 09_final_strategy_recommendation.sql
-- Adds rule-based strategy recommendations and returns the final ranking.

UPDATE final_scores AS f
SET strategic_recommendation =
    CASE
        WHEN f.economic_pull_score >= 60
             AND f.infrastructure_momentum_score >= 65
            THEN 'Industrial real estate, logistics facilities, worker housing, and industrial-linked residential projects.'
        WHEN f.final_hotspot_score >= 70
             AND f.risk_penalty >= 25
            THEN 'Selective land banking, phased development, and strict absorption testing. Avoid speculative high-end projects.'
        WHEN f.demand_conversion_score >= 65
             AND f.risk_penalty BETWEEN 20 AND 45
             AND (COALESCE(p.distance_to_hcmc_km, p.distance_to_hanoi_km) <= 60)
            THEN 'Affordable housing, mid-end residential, satellite township, and commuter-oriented development.'
        WHEN f.demand_conversion_score >= 55
             AND r.affordability_stress_score >= 70
            THEN 'Urban redevelopment, rental housing, affordable housing partnerships, and asset-light development models.'
        WHEN f.hotspot_archetype = 'Infrastructure-led but demand-uncertain'
            THEN 'Phased infrastructure-led entry, logistics or industrial support uses, and demand validation before large residential launches.'
        ELSE 'Monitor infrastructure delivery, FDI inflow, and absorption before large-scale entry.'
    END
FROM provinces p
JOIN real_estate_market r ON r.province_id = p.province_id
WHERE p.province_id = f.province_id
  AND r.year = f.year;

SELECT
    RANK() OVER (ORDER BY f.final_hotspot_score DESC) AS rank,
    p.province_name,
    p.region,
    f.infrastructure_momentum_score,
    f.demand_conversion_score,
    f.economic_pull_score,
    f.risk_penalty,
    f.final_hotspot_score,
    f.hotspot_archetype,
    f.strategic_recommendation
FROM final_scores f
JOIN provinces p ON p.province_id = f.province_id
ORDER BY rank;
