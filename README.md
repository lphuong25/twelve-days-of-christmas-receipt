# The Twelve Days of Christmas Receipt

What would the bill look like if you bought every gift in every verse
of *The Twelve Days of Christmas*? I modeled the song in PostgreSQL
using fictional unit prices. Each gift repeats from the day it first
appears through day 12.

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
running total and each gift's share of spending. Finally, I checked
that the daily and gift summaries both added up to $18,030.

## Run the queries

Open any of the three `.sql` files in PostgreSQL and run the full
statement. Each file includes its own sample data.