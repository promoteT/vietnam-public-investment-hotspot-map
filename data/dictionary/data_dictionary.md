# Data Dictionary

All raw values are sample data for portfolio demonstration. Replace with official provincial data when available.

## `provinces`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `province_id` | Unique province identifier | Integer | `3` | Primary key |
| `province_name` | Province or centrally governed city name | Text | `Dong Nai` | Uses English names without accents for portability |
| `region` | Broad geographic region | Text | `Southern` | Southern or Northern |
| `economic_zone` | Strategic economic zone classification | Text | `Southern Key Economic Zone` | Directional grouping |
| `distance_to_hcmc_km` | Approximate distance to Ho Chi Minh City | Kilometers | `35` | Blank for northern provinces |
| `distance_to_hanoi_km` | Approximate distance to Ha Noi | Kilometers | `55` | Blank for southern provinces |
| `notes` | Data caveat or source note | Text | `Sample data...` | Disclosure field |

## `public_investment`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `province_id` | Province identifier | Integer | `10` | Foreign key to `provinces` |
| `year` | Reporting year | Year | `2025` | Sample reference year |
| `public_investment_vnd_bn` | Public investment amount | VND billion | `31500` | Demonstration value |
| `disbursement_rate` | Estimated disbursement ratio | Decimal | `0.85` | 0 to 1 scale |
| `public_investment_per_capita` | Public investment per resident | VND million/person | `15.00` | Directional |
| `public_investment_to_grdp` | Public investment relative to GRDP | Decimal | `0.081` | Proxy for investment intensity |
| `yoy_growth` | Year-over-year growth in public investment | Decimal | `0.18` | Directional |
| `source_note` | Data caveat or source note | Text | `Sample data...` | Disclosure field |

## `infrastructure_projects`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `project_id` | Unique project identifier | Integer | `7` | Primary key |
| `project_name` | Project name | Text | `Long Thanh International Airport phase 1` | Demonstration project list |
| `province_id` | Province identifier | Integer | `3` | Foreign key to `provinces` |
| `project_type` | Infrastructure category | Text | `Airport` | Used for type weight |
| `status` | Project progress status | Text | `Under construction` | Used for status multiplier |
| `estimated_completion_year` | Expected completion year | Year | `2026` | Directional |
| `investment_value_vnd_bn` | Estimated project value | VND billion | `109000` | Demonstration value |
| `strategic_importance_score` | Analyst-assigned project importance | Score 0-100 | `98` | Input to infrastructure score |
| `connectivity_type` | Connectivity channel | Text | `Airport gateway` | Qualitative context |
| `source_note` | Data caveat or source note | Text | `Sample data...` | Disclosure field |

## `economic_indicators`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `province_id` | Province identifier | Integer | `2` | Foreign key to `provinces` |
| `year` | Reporting year | Year | `2025` | Sample reference year |
| `grdp_growth` | GRDP growth rate | Percent | `8.1` | Used in demand and economic pull scores |
| `fdi_registered_usd_mn` | Registered FDI | USD million | `3100` | Used as FDI score proxy |
| `number_of_fdi_projects` | Count of FDI projects | Projects | `210` | Used in economic pull score |
| `population` | Resident population | People | `2900000` | Context indicator |
| `population_growth` | Population growth rate | Percent | `2.4` | Used in demand conversion score |
| `urbanization_rate` | Urban population share | Percent | `84` | Used in demand conversion score |
| `avg_income_vnd_month` | Average monthly income | VND/month | `9200000` | Used as income score proxy |
| `employment_growth` | Employment growth rate | Percent | `3.8` | Used in economic pull score |
| `source_note` | Data caveat or source note | Text | `Sample data...` | Disclosure field |

## `real_estate_market`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `province_id` | Province identifier | Integer | `1` | Foreign key to `provinces` |
| `year` | Reporting year | Year | `2025` | Sample reference year |
| `housing_supply_units` | New housing supply | Units | `18000` | Directional |
| `absorption_rate` | Estimated market absorption | Percent | `68` | Higher is better |
| `avg_primary_price_vnd_m2` | Average primary selling price | VND/sqm | `145000000` | Directional |
| `land_price_index` | Land price index | Index | `180` | Base notional |
| `affordability_stress_score` | Affordability pressure | Score 0-100 | `88` | Higher means higher risk |
| `legal_bottleneck_score` | Legal and approval bottleneck risk | Score 0-100 | `70` | Higher means higher risk |
| `speculation_risk_score` | Speculative pricing risk | Score 0-100 | `72` | Higher means higher risk |
| `source_note` | Data caveat or source note | Text | `Sample data...` | Disclosure field |

## `final_scores`

| Field | Definition | Unit | Example | Notes |
|---|---|---|---|---|
| `province_id` | Province identifier | Integer | `10` | Foreign key to `provinces` |
| `year` | Scoring year | Year | `2025` | Model year |
| `infrastructure_momentum_score` | Normalized infrastructure score | Score 0-100 | `87.8` | Higher is better |
| `demand_conversion_score` | Normalized demand conversion score | Score 0-100 | `50.4` | Higher is better |
| `economic_pull_score` | Normalized FDI/economic score | Score 0-100 | `68.8` | Higher is better |
| `risk_penalty` | Composite risk penalty | Score 0-100 | `28.1` | Higher means more risk |
| `final_hotspot_score` | Final risk-adjusted score | Score 0-100 | `100.0` | Higher is stronger |
| `hotspot_archetype` | Strategy archetype | Text | `Infrastructure-led but demand-uncertain` | CASE WHEN classification |
| `strategic_recommendation` | Recommended real estate strategy | Text | `Industrial real estate...` | Rule-based recommendation |
