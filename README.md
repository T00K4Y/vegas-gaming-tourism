# Las Vegas Gaming & Tourism, 2005–2024

**Question:** Has Las Vegas growth come from more visitors, or from each visitor spending more? What does that mean for a casino operator?

**Tools:** SQL (SQLite, window functions), Python (pandas, matplotlib), Tableau Public

## Data
`data/lvcva_annual.csv`: annual visitor volume, room inventory, hotel occupancy, convention attendance, Clark County gaming revenue and airport passengers, compiled from Las Vegas Convention and Visitors Authority (LVCVA) reports:
- [Las Vegas Historical Statistics 1970–2023](https://res.cloudinary.com/simpleview/image/upload/v1709245093/clients/lasvegas/Las_Vegas_Historical_1970_to_2023_955bc042-3fec-40a3-a91b-a24533f6ae5f)
- [Executive Summary, December 2024](https://assets.simpleviewcms.com/simpleview/image/upload/v1/clients/lasvegas/ES_Dec2024_684d35ec-ba55-4b00-b568-60c496d69180.pdf) (2024 figures; revised 2023 gaming and airport figures)

## Key findings
- In 2024, visitors were **2.0% below** 2019 while Clark County gaming revenue was **31.0% above** 2019.
- Gaming revenue per visitor rose from **$244** in 2019 to **$326** in 2024 (**34%**); convention attendance reached **90%** of its 2019 level.
- At the 2020 trough, visitors were **55% below** 2019 and occupancy was **42.1%**.

Full tables: [`output/results.md`](output/results.md).

![Visitors vs spend](output/visitors_vs_spend.png)
![Recovery index](output/recovery_index.png)

## How it works
1. `analyze.py` loads the CSV into a SQLite database (`output/vegas.db`).
2. It runs the four queries in `sql/queries.sql`: year-over-year growth (LAG), gaming revenue per visitor, a recovery index against 2019, and an era comparison (CASE + GROUP BY).
3. It saves each query result as a CSV, a Tableau-ready file (`output/tableau_vegas.csv`), two charts and `output/results.md`.

## Run it
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python analyze.py
```

## Tableau dashboard
[Link to Tableau Public dashboard: add after publishing]
