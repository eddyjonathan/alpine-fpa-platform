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
Databricks (Unity Catalog, Delta Lake, SQL Warehouse) · dbt Core · Python · GitHub Actions · Power BI

## How the data flows
| Layer | Tool | What happens |
|---|---|---|
| Bronze | `COPY INTO` | Idempotent loads from a Unity Catalog Volume, money as `DECIMAL(18,2)`, lineage columns |
| Silver: staging | dbt | 10 models: rename and cast only. A macro limits dev builds to recent data via `target.name` |
| Silver: intermediate | dbt | Incremental GL (merge on `journal_line_id`, 3-day look-back for late entries), monthly grain, actuals + budget + forecasts stacked, P&L sign applied |
| Gold: marts | dbt | Star schema: P&L fact with a surrogate key, 7 dimensions, P&L layout from a seed |
| History | dbt snapshot | SCD2 history of the chart of accounts |
| Serving | Power BI | 4-page report, saved as `.pbip` in this repo |

## Data quality: 61 tests
- **Keys and integrity:** unique, not_null, relationships on every model
- **Grain:** no duplicated rows at month × entity × account × department × product line
- **Finance reconciliations:**
  - P&L revenue ties to sales volume (units × price) for every month, entity and product line
  - Forecast closed months equal actuals (6+6 and 9+3)

## The report
| Page | The question it answers |
|---|---|
| Overview | How are we doing? Revenue, gross margin, EBITDA, net income and full-year landing vs budget |
| P&L | The full income statement, actual vs budget, closed months only |
| Variance drivers | Why are we off budget? By country, month, account and department |
| Full-year landing | Where will we finish? Actuals for closed months + 9+3 forecast vs full-year budget |


## Engineering practices
- Protected `main`: every change goes through a pull request
- Conventional commits (`feat:`, `test:`, `docs:`, `chore:`)
- Secrets kept out of the repo (`profiles.yml` lives outside the project)
- Pinned dependencies (`requirements.txt`, `package-lock.yml`)
- CI: GitHub Actions runs `dbt build` on every pull request, as a required check
- Incremental model with merge and look-back for late-arriving journal entries
- SCD2 snapshot of the chart of accounts
- Surrogate key on the fact table (`dbt_utils.generate_surrogate_key`)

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
- [x] Bronze ingestion with COPY INTO
- [x] dbt staging, intermediate and marts (21 models, 61 tests)
- [x] CI with GitHub Actions
- [x] Power BI report (4 pages)
- [x] Incremental model, SCD2 snapshot, macros
