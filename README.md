# Vietnam Public Investment Hotspot Map

![SQL](https://img.shields.io/badge/SQL-PostgreSQL%20compatible-336791)
![Portfolio](https://img.shields.io/badge/Portfolio-Strategy%20Analytics-2E7D32)

## One-line summary

A SQL-based strategy model that screens which Vietnamese provinces are most likely to convert infrastructure spending into defendable, risk-adjusted real estate demand.

## Business question

Which Vietnamese provinces offer the best risk-adjusted real estate opportunity under the next public investment and infrastructure cycle?

## Why this matters

Vietnam is entering a new infrastructure-led growth cycle. However, not every province receiving public investment will become a real estate hotspot. This project builds a SQL-based scoring model to evaluate whether public investment and infrastructure upgrades can translate into real estate demand, based on connectivity, FDI, population growth, urbanization, income, absorption, and execution risk.

The objective is not to produce a flashy dashboard or a simplistic "top province" list. The objective is to show how a strategy team might structure a location-screening problem: define the transmission mechanism, separate opportunity from narrative, quantify risk, and translate the output into a practical market-entry view.

This repository is designed as a consulting-style portfolio case combining:

- SQL data modeling
- Infrastructure and public investment analysis
- Real estate demand logic
- Risk-adjusted geographic prioritization
- Clear strategic interpretation for decision-makers

## Strategy framework

The model evaluates each province across five layers that mirror a typical strategy screening stack:

| Layer | Strategic question |
|---|---|
| Public investment intensity | Is the province receiving meaningful public capital relative to its economic base and population? |
| Infrastructure connectivity upgrade | Are projects materially improving logistics, commuting, port access, airport access, or regional integration? |
| Economic pull | Are FDI, industrial activity, employment, and GRDP growth creating a durable demand engine? |
| Real estate demand potential | Can that macro activity convert into housing demand through migration, urbanization, income, and absorption? |
| Execution and speculation risk | Are affordability stress, legal bottlenecks, weak absorption, or land speculation likely to erode the opportunity? |

## Dataset overview

The sample dataset covers 12 provinces and cities chosen to reflect different infrastructure and demand stories:

| Region | Provinces and cities |
|---|---|
| Southern | Ho Chi Minh City, Binh Duong, Dong Nai, Long An, Ba Ria - Vung Tau, Tay Ninh |
| Northern | Ha Noi, Hung Yen, Bac Ninh, Hai Phong, Quang Ninh, Bac Giang |

The provincial set includes mature gateway cities, industrial satellites, port and logistics markets, spillover corridors, and watchlist provinces. That mix makes it possible to test whether infrastructure momentum is actually supported by demand conversion.

This repository uses sample data for portfolio demonstration. Replace it with official provincial and market data before using the framework for real market work. The rankings in this repository are not investment advice.

## Database schema

| Table | Purpose |
|---|---|
| `provinces` | Province metadata, region, economic zone, and distance to major demand centers |
| `public_investment` | Demonstration public investment intensity and disbursement indicators |
| `infrastructure_projects` | Project-level infrastructure status, type, value, and strategic importance |
| `economic_indicators` | FDI, GRDP growth, population, urbanization, income, and employment indicators |
| `real_estate_market` | Supply, absorption, pricing, affordability, legal, and speculation risk indicators |
| `final_scores` | Final modeled scores, archetypes, and strategic recommendations |

## Scoring methodology

The model is deliberately transparent. Every score is built from explainable components rather than opaque weighting.

| Score | Formula summary |
|---|---|
| Infrastructure Momentum Score | Project importance x status multiplier x project type weight, aggregated by province and normalized to 0-100 |
| Demand Conversion Score | 30% population growth + 25% FDI + 20% urbanization + 15% income + 10% GRDP growth |
| Economic Pull Score | 35% FDI value + 25% FDI project count + 20% GRDP growth + 20% employment growth |
| Risk Penalty | 30% affordability stress + 25% speculation risk + 25% legal bottleneck + 20% low absorption risk |
| Final Hotspot Score | 45% infrastructure + 35% demand conversion + 20% economic pull - risk penalty, then normalized for interpretation |

The key design choice is that infrastructure is treated as a catalyst, not proof of demand. A province can score strongly on connectivity and still rank lower once affordability stress, legal friction, or weak absorption are introduced.

## Key outputs

| Output | Description |
|---|---|
| `outputs/province_hotspot_ranking.csv` | Ranked province-level hotspot scorecard |
| `outputs/opportunity_risk_matrix.csv` | 2x2 opportunity-risk classification |
| `outputs/province_archetypes.csv` | Province archetype and explanation |
| `outputs/recommended_strategy_by_province.csv` | Real estate strategy, avoid list, and risk monitor |

## Key visual outputs

The visualization layer is intentionally lightweight. It exists to make the SQL outputs easier to scan in a portfolio context, not to turn the repository into a dashboard project. All visuals are based on sample portfolio data.

### Hotspot ranking

This chart shows the final risk-adjusted hotspot score by province, sorted from highest to lowest.

![Province hotspot ranking](visuals/hotspot_ranking.png)

### Opportunity-risk matrix

This chart plots final hotspot score against risk penalty and overlays the project thresholds used in the matrix logic.

![Opportunity-risk matrix](visuals/opportunity_risk_matrix.png)

### Score decomposition

This chart compares infrastructure momentum, demand conversion, economic pull, and risk penalty for each province to show why rankings diverge.

![Score decomposition](visuals/score_decomposition.png)

## Sample output

The tables below are excerpts from the generated sample outputs. They illustrate how the model is intended to communicate, not real-world investment recommendations.

### Top 5 province hotspot ranking

| Rank | Province | Region | Infrastructure | Demand conversion | Economic pull | Risk penalty | Final score | Archetype |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1 | Hai Phong | Northern | 87.8 | 50.4 | 68.8 | 28.1 | 100.0 | Infrastructure-led but demand-uncertain |
| 2 | Binh Duong | Southern | 54.6 | 80.5 | 60.9 | 23.0 | 99.1 | High-conviction hotspot |
| 3 | Dong Nai | Southern | 100.0 | 52.7 | 47.9 | 36.2 | 93.7 | Infrastructure-led but demand-uncertain |
| 4 | Bac Ninh | Northern | 29.2 | 56.3 | 72.3 | 28.7 | 74.6 | High-upside but high-risk hotspot |
| 5 | Bac Giang | Northern | 46.1 | 36.0 | 48.6 | 35.8 | 62.7 | Watchlist market |

### Opportunity-risk matrix

| Province | Final score | Risk penalty | Matrix quadrant | Interpretation |
|---|---:|---:|---|---|
| Binh Duong | 99.1 | 23.0 | High Opportunity / Low Risk | Strong opportunity signal with comparatively manageable sample risk. |
| Hai Phong | 100.0 | 28.1 | High Opportunity / High Risk | Strong opportunity signal, but execution and absorption controls remain important. |
| Dong Nai | 93.7 | 36.2 | High Opportunity / High Risk | Strong opportunity signal, but execution and absorption controls remain important. |
| Bac Ninh | 74.6 | 28.7 | High Opportunity / High Risk | Strong opportunity signal, but execution and absorption controls remain important. |
| Long An | 19.5 | 63.9 | Low Priority / Watchlist | Monitor infrastructure delivery, FDI inflow, and absorption before large-scale entry. |

### Province archetype examples

| Province | Archetype | What it means in practice |
|---|---|---|
| Binh Duong | High-conviction hotspot | Demand conversion is strong enough to support a clearer industrial-linked residential thesis. |
| Dong Nai | Infrastructure-led but demand-uncertain | The infrastructure story is powerful, but timing and speculation discipline still matter. |
| Bac Ninh | High-upside but high-risk hotspot | FDI pull is attractive, but entry needs tighter risk control and project selectivity. |
| Quang Ninh | Infrastructure-led but demand-uncertain | Connectivity is strong, but the demand base can be more cyclical and narrative-driven. |

### Strategic recommendation examples

| Province | Recommended strategy | Avoid | Key risk to monitor |
|---|---|---|---|
| Hai Phong | Industrial real estate, logistics facilities, port-linked warehousing, and selective residential near employment nodes. | Speculative high-end residential far from logistics and employment demand. | Infrastructure delivery timing and port-linked absorption. |
| Binh Duong | Industrial-linked residential, worker housing, mid-end residential, and logistics support facilities. | Overpriced luxury supply disconnected from local incomes. | Affordability pressure and industrial tenant demand. |
| Dong Nai | Selective land banking, airport-linked logistics, phased residential near employment clusters, and strict absorption testing. | Large speculative township launches before airport-linked demand is visible. | Long Thanh Airport timing and land speculation. |
| Ho Chi Minh City | Urban redevelopment, rental housing, affordable housing partnerships, and asset-light development models. | Land-heavy speculative projects requiring rapid price escalation. | Legal bottlenecks and affordability stress. |

## Example insights

| Insight | Strategic interpretation |
|---|---|
| Infrastructure momentum does not equal real estate demand | Dong Nai and Hai Phong screen strongly on infrastructure, but timing, absorption, and project delivery remain important. |
| Industrial demand has clearer transmission | Binh Duong, Bac Ninh, Hai Phong, and Dong Nai show more direct links between FDI, jobs, logistics, and housing demand. |
| Mature cities face affordability constraints | Ho Chi Minh City and Ha Noi have deep demand, but high price levels and land constraints reduce risk-adjusted attractiveness. |
| Satellite markets require discipline | Long An and Hung Yen can benefit from spillover, but entry should depend on absorption evidence and infrastructure delivery. |

These are demonstration insights based on sample data. They are not official rankings, not transaction-backed market advice, and not investment recommendations.

## How to run the SQL

The SQL scripts were written in a PostgreSQL-compatible style and intentionally kept simple. For local verification in this repository, the scripts were tested through SQLite for syntax and pipeline compatibility.

If you are using PostgreSQL, run the scripts sequentially from `01` through `09`.

```bash
psql -d your_database -f sql/01_create_tables.sql
psql -d your_database -f sql/02_insert_sample_data.sql
psql -d your_database -f sql/03_clean_data.sql
psql -d your_database -f sql/04_infrastructure_momentum.sql
psql -d your_database -f sql/05_demand_conversion.sql
psql -d your_database -f sql/06_risk_adjusted_hotspot.sql
psql -d your_database -f sql/07_archetype_classification.sql
psql -d your_database -f sql/08_opportunity_risk_matrix.sql
psql -d your_database -f sql/09_final_strategy_recommendation.sql
```

The generated CSVs under `outputs/` and `data/processed/` are included so reviewers can inspect the result without running a database.

## How to generate visuals

The repository includes a small Python script that reads the final CSV outputs and writes static PNG charts into `visuals/`.

```bash
python scripts/generate_visuals.py
```

The script uses `pandas` and `matplotlib` only. It reads from `outputs/`, creates `visuals/` if needed, and regenerates the portfolio charts shown above.

## Limitations

This project uses directional sample data. The scores are not official statistics, transaction-based valuations, or investment recommendations. Province-level aggregation can hide district-level differences, and infrastructure delay risk is simplified through status multipliers. A production-grade version should use official provincial statistics, transaction-level real estate data, project delivery evidence, and district-level spatial granularity.

Just as important, the final ranking is relative to this demonstration sample. A different province set, different weighting scheme, or real underlying data could change the ordering materially.

## Next steps

1. Replace sample CSVs with official provincial data.
2. Add district-level geography for major provinces.
3. Add real transaction and absorption data by product segment.
4. Track infrastructure project schedule changes over time.
5. Create a reproducible SQL export process for refreshed outputs.

## Repository structure

```text
vietnam-public-investment-hotspot-map/
├── data/
│   ├── raw/
│   ├── processed/
│   └── dictionary/
├── docs/
├── outputs/
├── scripts/
├── sql/
├── visuals/
├── README.md
├── LICENSE
├── .gitignore
└── LINKEDIN_POST.md
```
