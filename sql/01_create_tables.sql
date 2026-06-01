-- 01_create_tables.sql
-- Creates the core tables for the Vietnam public investment hotspot model.

DROP TABLE IF EXISTS final_scores;
DROP TABLE IF EXISTS real_estate_market;
DROP TABLE IF EXISTS economic_indicators;
DROP TABLE IF EXISTS infrastructure_projects;
DROP TABLE IF EXISTS public_investment;
DROP TABLE IF EXISTS provinces;

CREATE TABLE provinces (
    province_id INTEGER PRIMARY KEY,
    province_name TEXT,
    region TEXT,
    economic_zone TEXT,
    distance_to_hcmc_km NUMERIC,
    distance_to_hanoi_km NUMERIC,
    notes TEXT
);

CREATE TABLE public_investment (
    province_id INTEGER,
    year INTEGER,
    public_investment_vnd_bn NUMERIC,
    disbursement_rate NUMERIC,
    public_investment_per_capita NUMERIC,
    public_investment_to_grdp NUMERIC,
    yoy_growth NUMERIC,
    source_note TEXT
);

CREATE TABLE infrastructure_projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT,
    province_id INTEGER,
    project_type TEXT,
    status TEXT,
    estimated_completion_year INTEGER,
    investment_value_vnd_bn NUMERIC,
    strategic_importance_score NUMERIC,
    connectivity_type TEXT,
    source_note TEXT
);

CREATE TABLE economic_indicators (
    province_id INTEGER,
    year INTEGER,
    grdp_growth NUMERIC,
    fdi_registered_usd_mn NUMERIC,
    number_of_fdi_projects INTEGER,
    population NUMERIC,
    population_growth NUMERIC,
    urbanization_rate NUMERIC,
    avg_income_vnd_month NUMERIC,
    employment_growth NUMERIC,
    source_note TEXT
);

CREATE TABLE real_estate_market (
    province_id INTEGER,
    year INTEGER,
    housing_supply_units NUMERIC,
    absorption_rate NUMERIC,
    avg_primary_price_vnd_m2 NUMERIC,
    land_price_index NUMERIC,
    affordability_stress_score NUMERIC,
    legal_bottleneck_score NUMERIC,
    speculation_risk_score NUMERIC,
    source_note TEXT
);

CREATE TABLE final_scores (
    province_id INTEGER,
    year INTEGER,
    infrastructure_momentum_score NUMERIC,
    demand_conversion_score NUMERIC,
    economic_pull_score NUMERIC,
    risk_penalty NUMERIC,
    final_hotspot_score NUMERIC,
    hotspot_archetype TEXT,
    strategic_recommendation TEXT
);
