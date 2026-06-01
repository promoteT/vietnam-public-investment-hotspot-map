# Methodology

## Why public investment alone is not enough

Public investment can change the economic potential of a province, but it does not automatically create real estate demand. A new airport, ring road, port, or expressway may improve accessibility, but real estate demand still depends on whether households, employers, investors, and developers can convert that accessibility into actual use.

This project treats infrastructure as a catalyst, not a conclusion. The model asks whether infrastructure is supported by economic pull, demographic demand, affordability, absorption, and execution credibility.

## The 5-layer framework

| Layer | Purpose |
|---|---|
| Public investment intensity | Measures the scale and momentum of provincial public investment. |
| Connectivity upgrade | Evaluates how infrastructure projects improve logistics, commuting, airport access, port access, or urban expansion. |
| Economic pull | Measures the ability of FDI, employment growth, and GRDP growth to create durable demand. |
| Residential demand potential | Tests whether population growth, urbanization, income, and absorption support real housing demand. |
| Execution/speculation risk | Penalizes provinces where affordability stress, legal bottlenecks, speculation, or low absorption can weaken outcomes. |

## Score formulas

### Infrastructure Momentum Score

Project base score:

```text
strategic_importance_score x status_multiplier x type_weight
```

Status multiplier:

| Status | Multiplier |
|---|---:|
| Completed | 1.0 |
| Under construction | 0.8 |
| Approved | 0.6 |
| Proposed | 0.3 |
| Otherwise | 0.1 |

Type weight:

| Project type | Weight |
|---|---:|
| Airport | 1.30 |
| Expressway | 1.25 |
| Ring road | 1.20 |
| Port | 1.20 |
| Metro | 1.15 |
| Railway | 1.15 |
| Bridge | 1.10 |
| Industrial connectivity | 1.10 |
| Otherwise | 1.00 |

The project scores are aggregated by province and normalized to a 0-100 score.

### Demand Conversion Score

```text
30% population_growth_score
+ 25% fdi_growth_score
+ 20% urbanization_score
+ 15% income_growth_score
+ 10% grdp_growth_score
```

The model uses min-max normalization for each component.

### Economic Pull Score

```text
35% fdi_registered_score
+ 25% number_of_fdi_projects_score
+ 20% grdp_growth_score
+ 20% employment_growth_score
```

This score emphasizes whether the province can generate demand through jobs, industrial growth, and business formation.

### Risk Penalty

```text
30% affordability_stress_score
+ 25% speculation_risk_score
+ 25% legal_bottleneck_score
+ 20% low_absorption_risk_score
```

Low absorption risk is calculated as:

```text
100 - absorption_rate_score
```

### Final Hotspot Score

Raw score:

```text
45% Infrastructure Momentum Score
+ 35% Demand Conversion Score
+ 20% Economic Pull Score
- Risk Penalty
```

The raw score is then min-max normalized to 0-100 for easier interpretation across the 12-province sample. Scores are capped between 0 and 100.

## Why risk-adjusted scoring matters

High-growth markets often look attractive before execution risk is considered. In real estate, risk can come from slow legal approvals, weak absorption, affordability gaps, speculative land pricing, or delayed infrastructure delivery. A risk-adjusted approach helps distinguish investable demand from headline momentum.

## How to interpret archetypes

| Archetype | Interpretation |
|---|---|
| High-conviction hotspot | Strong final score, strong demand conversion, and manageable risk. |
| Infrastructure-led but demand-uncertain | Major infrastructure catalyst, but demand indicators have not fully caught up. |
| Demand-led organic growth market | Strong demand fundamentals even without the highest infrastructure score. |
| High-upside but high-risk hotspot | Attractive upside, but risk controls and phasing are critical. |
| Industrial/logistics-led hotspot | Economic pull and infrastructure are both linked to industrial or logistics demand. |
| Mature but affordability-constrained market | Deep demand, but high pricing and land constraints reduce risk-adjusted appeal. |
| Watchlist market | Requires more evidence before large-scale entry. |

## Methodological limitations

- The project uses sample data for portfolio demonstration.
- The sample data is directional, not official.
- Transaction-level housing data is not included.
- Land speculation is difficult to measure with province-level indicators.
- Infrastructure delivery can be delayed, reprioritized, or rescoped.
- Province-level aggregation may hide large district-level differences.
- Weighting choices are judgment-based and should be recalibrated for production use.
