# Business context

## The company
Alpine Trail Outfitters sells outdoor equipment (hiking, camping, cycling,
winter sports). The headquarters is in Luxembourg, with subsidiaries in France,
Germany and Belgium. About €65–71M revenue a year, about 230 employees.
Each country is a separate legal company ("entity") with its own accounts.

## Who needs the data
- **The CFO** wants one answer every month: *"Are we making the profit we planned?"*
- **The FP&A team** (financial planning & analysis) builds the budget, updates
  the forecast, and explains every gap between plan and reality.
- **Country managers** need their own entity's figures, and only theirs.

## The problem today
Every month, after the books are closed ("month-end close"):
1. Each country exports its accounting data to Excel.
2. An FP&A analyst copies four files into one workbook, by hand.
3. They paste the budget next to it and compute the differences.
4. Formulas break, someone uses last month's file, numbers don't tie.

It takes days, and nobody fully trusts the result.

## What this platform delivers
One automated, tested pipeline that produces:
- **One consolidated P&L** for the group and for each entity, every month
- **Budget vs Actual**: what we planned against what really happened
- **Forecast**: where the year is expected to land
- **Traceability**: every number can be traced back to the journal lines behind it

## The questions it must answer
1. What is our profit this month, this year, by entity?
2. Where are we above or below budget, and by how much?
3. Is each gap **favourable** (good for profit) or **unfavourable**?
4. Where will we finish the year, based on the latest forecast?
5. Which product lines, departments and countries drive the gaps?

## Glossary
| Term | Meaning |
|---|---|
| **P&L** (profit and loss) | The income statement: revenue minus all costs = profit |
| **General ledger (GL)** | The company's complete accounting record |
| **Journal line** | One booking in the GL (an invoice, a salary payment…) |
| **Chart of accounts** | The list of all accounts (Product Revenue, Rent, Salaries…) |
| **Entity** | A legal company in the group (LU, FR, DE, BE) |
| **Cost centre** | The department responsible for a cost (Sales, IT, Finance…) |
| **Actual** | What really happened, from the GL |
| **Budget** | The plan approved before the year starts |
| **Forecast 6+6 / 9+3** | Mid-year update: 6 (or 9) months of actuals + re-estimated remaining months |
| **Variance** | Actual minus Budget |
| **Favourable / unfavourable** | Whether a variance helps or hurts profit (more revenue = good, more cost = bad) |
| **COGS** | Cost of goods sold: what it costs to make or buy what we sell |
| **Opex** | Operating expenses: salaries, rent, marketing, IT… |
| **Gross profit** | Revenue − COGS |
| **EBITDA** | Profit before interest, tax, depreciation and amortization: a measure of operating performance |
| **Net income** | The final profit, after everything |

## How the layers solve the problem
| Layer | Role in the story |
|---|---|
| Bronze | Collect every country's data in one place, exactly as received |
| Staging | Make it clean and consistent (types, names) |
| Intermediate | Put actuals and budget side by side, with the right sign |
| Marts | A simple model the finance team can explore in Power BI |
| Tests | Prove the numbers tie, so nobody has to check them by hand |