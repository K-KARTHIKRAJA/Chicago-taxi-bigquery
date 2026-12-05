# Chicago Taxi Trips: Cloud SQL Analytics

**Day 5 of #6Days6Skills6Creations (Emerging Technology: Cloud)**

SQL analysis of **26.98 million** Chicago taxi trips (2019 to 2022) in Google BigQuery, with a Looker Studio dashboard.

🔗 **Live dashboard:** https://datastudio.google.com/reporting/2221db9b-9ded-49c9-b9f0-91565022eb99

![Dashboard](screenshots/dashboard.png)

## Business questions
1. Which days and hours are busiest?
2. How did COVID change demand?
3. Which payment types dominate, and what is the real tip rate?
4. Which companies lead the market?
5. Does fare per mile change by time of day?

## Headline numbers
| Metric | Value |
|---|---|
| Trips analyzed (after cleaning) | 26,982,232 |
| Total revenue (fare, tips, tolls, extras) | $571.7M |
| Period | Jan 2019 to Dec 2022 |

## Key findings
- **Busiest slot:** Friday 5 PM (336,210 trips). Thursday 5 PM is almost identical (336,202). All top 10 slots are weekday afternoons from 4 to 6 PM.
- **COVID impact:** monthly trips fell from 892,963 in Jan 2020 to **45,085 in Apr 2020 (down 95%)**. By Oct 2022 they had recovered to 529,813, about 43% of the Oct 2019 level (1,223,036).
- **Payment mix:** credit card 45.8%, cash 42.7%, mobile 4.0%. The **credit card tip rate is 22.3%** of fare and mobile is 19.7%.
- **Market share:** Taxi Affiliation Services leads with **20.2%** of trips, followed by Flash Cab at 19.1%. The top two companies hold about 39%.
- **Fare per mile:** highest at 2 AM ($3.78) and lowest at 5 AM ($3.02). The evening rush (5 to 6 PM) is also high at $3.68.
- **Trip length:** trips are longest around 3 PM (19.6 min) and shortest around 2 AM (11.5 min).
- **Company outlier:** Taxi Affiliation Services shows $4.49 per mile, versus about $3.0 to $3.7 for the other top companies. I did not investigate why.

## Data cleaning
- Removed trips with zero fare, zero miles, under 1 minute or over 3 hours, and trips over 100 miles
- Aggregated to date, hour, payment type and company before dashboarding
- Stored sums instead of averages, so averages are calculated correctly (`SUM(fare) / SUM(trips)`)

## Data quality notes
- **Cash tips are not recorded.** Cash trips show a 0.0% tip rate, which is a recording gap, not rider behavior. Tip analysis uses card and mobile trips.
- **May 2019 looks abnormal** (2.5M trips, nearly double neighbouring months).
- **Jan, Mar and May 2022 are almost empty** (9K, 9K and 35K trips), which looks like missing data in the public table. I did not treat these as real demand drops, and I did not investigate the cause.

## Tools
Google BigQuery (sandbox), SQL, Looker Studio

## Limitations
- Taxis only (no Uber or Lyft), so the post-COVID recovery does not show total ride demand
- Data covers 2019 to 2022 only
- The anomalies above affect monthly and yearly comparisons
- Sandbox tables expire after 60 days, so the live dashboard may stop updating. Re-run `sql/01_create_summary_table.sql` to rebuild, or see `dashboard.pdf` for a permanent copy

## How to reproduce
1. Create a free BigQuery sandbox project and a dataset `chicago_taxi` (location: US)
2. Replace `YOUR_PROJECT_ID` in the SQL files with your project ID
3. Run `sql/01_create_summary_table.sql`, then the other queries
4. Connect `taxi_summary` to Looker Studio

## Project structure
```
chicago-taxi-bigquery/
├── sql/ (01 to 06 .sql files)
├── screenshots/dashboard.png
├── dashboard.pdf
└── README.md
```

## Author
**Karthikraja K**
- GitHub: [K-KARTHIKRAJA](https://github.com/K-KARTHIKRAJA)
- LinkedIn: https://www.linkedin.com/in/karthikraja-k-data-analyst

## Challenge progress
- Day 1: AI Spam Message Detector
- Day 2: [Expense Tracker](https://expense-tracker-7.streamlit.app/)
- Day 3: [Telco Churn Analysis](https://github.com/K-KARTHIKRAJA/Telco-churn-analysis)
- Day 4: [Skill-Gap Analyzer](https://github.com/K-KARTHIKRAJA/Skill-gap-analyzer)
- Day 5: Chicago Taxi Cloud Analytics (this project)
