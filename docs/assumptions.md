# Assumptions

## Core assumptions

- The project uses sample data for portfolio demonstration.
- Scores are directional and should not be interpreted as official rankings.
- Weighting choices are judgment-based and should be stress-tested for professional use.
- The SQL scripts were written in a PostgreSQL-compatible style.
- Local validation for this repository was done through SQLite to check syntax and pipeline compatibility.
- Infrastructure status affects credibility of future impact.
- A high infrastructure score does not automatically mean real estate opportunity.
- Real estate opportunity depends on demand conversion and risk, not only construction activity.
- The model uses province-level indicators, which may hide district-level variation.

## How to replace sample data with real data

1. Replace the files in `data/raw/` with official or market-sourced datasets.
2. Keep the same column names and data types where possible.
3. If you are using PostgreSQL, run the SQL scripts sequentially from `sql/01_create_tables.sql` through `sql/09_final_strategy_recommendation.sql`.
4. Load the new data into the tables.
5. Review the scoring outputs after the full sequence completes.
6. Review the output tables and export the refreshed CSVs.
7. Update `docs/strategic_insights.md` to reflect the new evidence.

## Interpretation assumptions

The model assumes that infrastructure has the highest strategic weight, but only when combined with demand and economic pull. Demand conversion receives a high weight because real estate demand needs end users, not only transport projects. Economic pull is weighted separately to capture industrial, logistics, and FDI-led demand channels.

Risk is subtracted rather than treated as another positive score because affordability stress, speculation, legal bottlenecks, and weak absorption can directly erode the investability of a market.
