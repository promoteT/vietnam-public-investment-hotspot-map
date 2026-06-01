-- 03_clean_data.sql
-- Creates cleaned views with basic null handling and normalized naming.

DROP VIEW IF EXISTS v_clean_real_estate;
DROP VIEW IF EXISTS v_clean_economic_indicators;
DROP VIEW IF EXISTS v_clean_public_investment;
DROP VIEW IF EXISTS v_clean_projects;

CREATE VIEW v_clean_projects AS
SELECT
    project_id,
    TRIM(project_name) AS project_name,
    province_id,
    TRIM(project_type) AS project_type,
    TRIM(status) AS status,
    estimated_completion_year,
    investment_value_vnd_bn,
    strategic_importance_score,
    TRIM(connectivity_type) AS connectivity_type,
    source_note
FROM infrastructure_projects;

CREATE VIEW v_clean_public_investment AS
SELECT
    province_id,
    year,
    COALESCE(public_investment_vnd_bn, 0) AS public_investment_vnd_bn,
    COALESCE(disbursement_rate, 0) AS disbursement_rate,
    COALESCE(public_investment_per_capita, 0) AS public_investment_per_capita,
    COALESCE(public_investment_to_grdp, 0) AS public_investment_to_grdp,
    COALESCE(yoy_growth, 0) AS yoy_growth,
    source_note
FROM public_investment;

CREATE VIEW v_clean_economic_indicators AS
SELECT
    province_id,
    year,
    COALESCE(grdp_growth, 0) AS grdp_growth,
    COALESCE(fdi_registered_usd_mn, 0) AS fdi_registered_usd_mn,
    COALESCE(number_of_fdi_projects, 0) AS number_of_fdi_projects,
    COALESCE(population, 0) AS population,
    COALESCE(population_growth, 0) AS population_growth,
    COALESCE(urbanization_rate, 0) AS urbanization_rate,
    COALESCE(avg_income_vnd_month, 0) AS avg_income_vnd_month,
    COALESCE(employment_growth, 0) AS employment_growth,
    source_note
FROM economic_indicators;

CREATE VIEW v_clean_real_estate AS
SELECT
    province_id,
    year,
    COALESCE(housing_supply_units, 0) AS housing_supply_units,
    COALESCE(absorption_rate, 0) AS absorption_rate,
    COALESCE(avg_primary_price_vnd_m2, 0) AS avg_primary_price_vnd_m2,
    COALESCE(land_price_index, 0) AS land_price_index,
    COALESCE(affordability_stress_score, 0) AS affordability_stress_score,
    COALESCE(legal_bottleneck_score, 0) AS legal_bottleneck_score,
    COALESCE(speculation_risk_score, 0) AS speculation_risk_score,
    source_note
FROM real_estate_market;
