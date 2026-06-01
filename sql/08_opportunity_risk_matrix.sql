-- 08_opportunity_risk_matrix.sql
-- Produces the 2x2 opportunity-risk matrix.

SELECT
    p.province_name,
    p.region,
    f.final_hotspot_score,
    f.risk_penalty,
    CASE
        WHEN f.final_hotspot_score >= 70 AND f.risk_penalty < 25
            THEN 'High Opportunity / Low Risk'
        WHEN f.final_hotspot_score >= 70 AND f.risk_penalty >= 25
            THEN 'High Opportunity / High Risk'
        WHEN f.final_hotspot_score BETWEEN 50 AND 69 AND f.risk_penalty < 25
            THEN 'Moderate Opportunity / Low Risk'
        ELSE 'Low Priority / Watchlist'
    END AS matrix_quadrant,
    CASE
        WHEN f.final_hotspot_score >= 70 AND f.risk_penalty < 25
            THEN 'Strong opportunity signal with comparatively manageable sample risk.'
        WHEN f.final_hotspot_score >= 70 AND f.risk_penalty >= 25
            THEN 'Strong opportunity signal, but execution and absorption controls remain important.'
        WHEN f.final_hotspot_score BETWEEN 50 AND 69 AND f.risk_penalty < 25
            THEN 'Moderate opportunity with manageable risk; monitor for stronger demand evidence.'
        ELSE 'Monitor infrastructure delivery, FDI inflow, and absorption before large-scale entry.'
    END AS interpretation
FROM final_scores f
JOIN provinces p ON p.province_id = f.province_id
ORDER BY f.final_hotspot_score DESC;
