-- 05_demand_conversion.sql
-- Builds normalized component scores for demand conversion, economic pull, and risk.

DROP VIEW IF EXISTS v_risk_penalty;
DROP VIEW IF EXISTS v_economic_pull;
DROP VIEW IF EXISTS v_demand_conversion;

CREATE VIEW v_demand_conversion AS
WITH normalized AS (
    SELECT
        province_id,
        year,
        100.0 * (population_growth - MIN(population_growth) OVER ()) / NULLIF(MAX(population_growth) OVER () - MIN(population_growth) OVER (), 0) AS population_growth_score,
        100.0 * (fdi_registered_usd_mn - MIN(fdi_registered_usd_mn) OVER ()) / NULLIF(MAX(fdi_registered_usd_mn) OVER () - MIN(fdi_registered_usd_mn) OVER (), 0) AS fdi_growth_score,
        100.0 * (urbanization_rate - MIN(urbanization_rate) OVER ()) / NULLIF(MAX(urbanization_rate) OVER () - MIN(urbanization_rate) OVER (), 0) AS urbanization_score,
        100.0 * (avg_income_vnd_month - MIN(avg_income_vnd_month) OVER ()) / NULLIF(MAX(avg_income_vnd_month) OVER () - MIN(avg_income_vnd_month) OVER (), 0) AS income_growth_score,
        100.0 * (grdp_growth - MIN(grdp_growth) OVER ()) / NULLIF(MAX(grdp_growth) OVER () - MIN(grdp_growth) OVER (), 0) AS grdp_growth_score
    FROM v_clean_economic_indicators
)
SELECT
    province_id,
    year,
    ROUND(0.30 * population_growth_score
        + 0.25 * fdi_growth_score
        + 0.20 * urbanization_score
        + 0.15 * income_growth_score
        + 0.10 * grdp_growth_score, 1) AS demand_conversion_score
FROM normalized;

CREATE VIEW v_economic_pull AS
WITH normalized AS (
    SELECT
        province_id,
        year,
        100.0 * (fdi_registered_usd_mn - MIN(fdi_registered_usd_mn) OVER ()) / NULLIF(MAX(fdi_registered_usd_mn) OVER () - MIN(fdi_registered_usd_mn) OVER (), 0) AS fdi_registered_score,
        100.0 * (number_of_fdi_projects - MIN(number_of_fdi_projects) OVER ()) / NULLIF(MAX(number_of_fdi_projects) OVER () - MIN(number_of_fdi_projects) OVER (), 0) AS number_of_fdi_projects_score,
        100.0 * (grdp_growth - MIN(grdp_growth) OVER ()) / NULLIF(MAX(grdp_growth) OVER () - MIN(grdp_growth) OVER (), 0) AS grdp_growth_score,
        100.0 * (employment_growth - MIN(employment_growth) OVER ()) / NULLIF(MAX(employment_growth) OVER () - MIN(employment_growth) OVER (), 0) AS employment_growth_score
    FROM v_clean_economic_indicators
)
SELECT
    province_id,
    year,
    ROUND(0.35 * fdi_registered_score
        + 0.25 * number_of_fdi_projects_score
        + 0.20 * grdp_growth_score
        + 0.20 * employment_growth_score, 1) AS economic_pull_score
FROM normalized;

CREATE VIEW v_risk_penalty AS
WITH absorption AS (
    SELECT
        province_id,
        year,
        affordability_stress_score,
        legal_bottleneck_score,
        speculation_risk_score,
        100.0 * (absorption_rate - MIN(absorption_rate) OVER ()) / NULLIF(MAX(absorption_rate) OVER () - MIN(absorption_rate) OVER (), 0) AS absorption_rate_score
    FROM v_clean_real_estate
)
SELECT
    province_id,
    year,
    ROUND(0.30 * affordability_stress_score
        + 0.25 * speculation_risk_score
        + 0.25 * legal_bottleneck_score
        + 0.20 * (100 - absorption_rate_score), 1) AS risk_penalty
FROM absorption;

SELECT
    p.province_name,
    d.demand_conversion_score,
    e.economic_pull_score,
    r.risk_penalty
FROM provinces p
JOIN v_demand_conversion d ON d.province_id = p.province_id
JOIN v_economic_pull e ON e.province_id = p.province_id AND e.year = d.year
JOIN v_risk_penalty r ON r.province_id = p.province_id AND r.year = d.year
ORDER BY d.demand_conversion_score DESC;
