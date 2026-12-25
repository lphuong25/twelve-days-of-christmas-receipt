# The Twelve Days of Christmas Receipt

What would the bill look like if you bought every gift in every verse
of *The Twelve Days of Christmas*? I modeled the song in PostgreSQL
using fictional unit prices, then built a Power BI dashboard to explore
spending, budget scenarios, and inventory shortages. Each gift repeats
from the day it first appears through day 12.

## Results

| Metric | Result |
| --- | ---: |
| Receipt lines | 78 |
| Gift units | 364 |
| Day 12 spending | $5,010.00 |
| Total spending across all 12 days | $18,030.00 |
| Highest-spend gift | Gold rings ($4,000.00) |

Gold rings accounted for 22.19% of the total bill. Gold rings, dancing
ladies, and leaping lords together accounted for $9,100, or 50.47%.

## How I built it

I used `generate_series(1, 12)` to create the calendar, then joined
each day to the gifts introduced on or before that day. That one join
turned 12 gift definitions into 78 receipt lines.

I grouped those lines by day to calculate daily spending and by gift
to see what drove the bill. I used window functions to calculate the
running total and each gift's share of spending. I checked that the
daily and gift summaries both added up to $18,030, then compared that
spending with three budgets and checked cumulative demand against
starting stock. The CSV exports feed the Power BI dashboard.

## Budget scenarios

| Budget | First day over budget | Final balance |
| --- | --- | ---: |
| $10,000 | Day 11 | -$8,030.00 |
| $15,000 | Day 12 | -$3,030.00 |
| $20,000 | Stays within budget | $1,970.00 |

## Inventory shortages

| Gift | First shortage day | Extra units needed |
| --- | ---: | ---: |
| French hen | 11 | 6 |
| Gold ring | 11 | 10 |
| Laying goose | 12 | 6 |

The other nine gifts have enough starting stock for all 12 days.

## Project files

| File | Purpose |
| --- | --- |
| [01_daily_receipt.sql](01_daily_receipt.sql) | Daily receipt lines, units, spending, and running total |
| [02_spend_by_gift.sql](02_spend_by_gift.sql) | Spending and percentage of total by gift |
| [03_receipt_check.sql](03_receipt_check.sql) | Receipt totals for validation |
| [04_budget_check.sql](04_budget_check.sql) | Compare $10,000, $15,000, and $20,000 budgets |
| [05_inventory_check.sql](05_inventory_check.sql) | Identify shortage days and extra units needed |
| [12giftsofcm.sql](12giftsofcm.sql) | Original receipt totals query |
| [daily_spend.csv](daily_spend.csv) | Daily spending export |
| [budget_scenario.csv](budget_scenario.csv) | Budget scenario export |
| [inventory.csv](inventory.csv) | Inventory check export |
| [twelve-days-of-christmas.pbix](twelve-days-of-christmas.pbix) | Power BI dashboard |

## Run the queries

Open any `.sql` file in PostgreSQL and run the full statement. Each file
includes its own sample data, so no database setup or external tables
are required.

To explore the dashboard, download the `.pbix` file and open it in
Power BI Desktop. Use the budget selector to compare the three scenarios.
If refreshing the data, update the CSV source paths to your local copies.

## Dashboard previews

### $10,000 budget

![Power BI dashboard with a $10,000 budget](image-1.png)

### $15,000 budget

![Power BI dashboard with a $15,000 budget](image.png)

### $20,000 budget

![Power BI dashboard with a $20,000 budget](image-2.png)
