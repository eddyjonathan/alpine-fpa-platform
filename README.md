# Alpine Trail Outfitters — FP&A Data Platform

End-to-end FP&A (financial planning & analysis) platform on **Databricks + dbt Core**:
it turns raw accounting exports from 4 countries into one tested, consolidated P&L
with Budget vs Actual and forecast reporting.

![Architecture](docs/architecture.png)
## Lineage
Generated with `dbt docs`: every model traced back to its source tables.
![dbt lineage](docs/lineage.png)

## Business context
What problem this platform solves, who uses it, and a glossary of the finance terms:
[docs/business_context.md](docs/business_context.md)

## Tech stack
Databricks (Unity Catalog, Delta Lake, SQL Warehouse) · dbt Core · Python · Git / GitHub · Power BI

## How the data flows
| Layer | Tool | What happens |
|---|---|---|
| Bronze | `COPY INTO` | Idempotent loads from a Unity Catalog Volume, money as `DECIMAL(18,2)`, lineage columns |
| Silver: staging | dbt | 10 models: rename and cast only, one per source |
| Silver: intermediate | dbt | Actuals aggregated to monthly grain, stacked with budget and forecasts, P&L sign applied |
| Gold: marts | dbt | Star schema: 6 dimensions + `fct_pnl_monthly` |

## Data quality: 56 tests
- **Keys and integrity:** unique, not_null, relationships on every model
- **Grain:** no duplicated rows at month × entity × account × department × product line
- **Finance reconciliations:**
  - P&L revenue ties to sales volume (units × price) for every month, entity and product line
  - Forecast closed months equal actuals (6+6 and 9+3)

## Engineering practices
- Protected `main`: every change goes through a pull request
- Conventional commits (`feat:`, `test:`, `docs:`, `chore:`)
- Secrets kept out of the repo (`profiles.yml` lives outside the project)
- Pinned dependencies (`requirements.txt`, `package-lock.yml`)

## Project structure
```
ingestion/     Databricks notebook: CSV → Bronze with COPY INTO
dbt/           dbt project: staging, intermediate, marts, tests
docs/          Business context, architecture diagram
```

## How to run the dbt project
```bash
pip install --requirement requirements.txt
cd dbt
dbt deps
dbt build
```

## Status
- [x] Bronze ingestion
- [x] dbt staging, intermediate and marts
- [x] 56 data tests, including finance reconciliations
- [x] CI with GitHub Actions
- [ ] Power BI P&L and Budget vs Actual report
