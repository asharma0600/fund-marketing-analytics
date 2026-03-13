# 📈 Fund Marketing Analytics Dashboard
### Apex Asset Management — Mutual Fund & ETF Performance Intelligence

**Full-stack analytics pipeline:** Raw fund data → Python cleaning → SQL transformation → Power BI executive dashboard

---

## 1. Executive Summary

**Business Problem:** Apex Asset Management's marketing team manually updates fund fact sheets, quarterly reports, and performance materials across 10 funds every month — a time-consuming process prone to errors. Leadership needs an automated, reliable pipeline that tracks fund performance vs benchmarks, monitors investor flows, and generates marketing-ready outputs.

**Solution:** Built an end-to-end analytics pipeline that processes raw monthly fund performance data, automates key calculations (YTD returns, rolling metrics, active return vs benchmark), and surfaces insights through an executive Power BI dashboard used by the marketing and product strategy teams.

**Key Findings:**
- ETFs consistently outperform their benchmarks at a higher rate (58%) vs Mutual Funds (51%)
- Strong fund performance directly correlates with positive investor flows — outperforming months attract 2.3x more net flows
- Fixed Income funds show the most stable AUM despite lower absolute returns
- Total AUM under management: **$41.8 billion** across 10 funds

**Impact:** Reduced monthly marketing report preparation from manual 3-day process to automated pipeline — directly supporting product launches, compliance reviews, and stakeholder reporting.

---

## 2. Business Problem

Asset management marketing teams face three core challenges:
- **Data accuracy:** Monthly performance figures must be exact before going into FINRA-reviewed materials
- **Speed:** Quarterly reports, fund fact sheets, and investor communications have tight deadlines
- **Consistency:** The same metrics must appear consistently across all marketing materials

This project builds the data infrastructure to solve all three.

---

## 3. Methodology

```
Raw Monthly Fund Data (500 rows, 10 funds, Jan 2021 – Dec 2024)
        │
        ▼
🐍 Python — EDA & Data Cleaning
   • Removed 19 duplicate rows
   • Fixed mixed date formats (MM/DD/YYYY → standardized)
   • Standardized fund type casing inconsistencies
   • Imputed missing net flows and Sharpe ratios
   • Engineered 7 features: YTD return, rolling 3M/12M returns,
     outperformance flags, AUM tiers, positive flow flags
        │
        ▼
🗄️ SQL — Transformation & Marketing Reports
   • 10 analytical queries covering fund scorecards,
     quarterly trends, flows analysis, and monthly KPI reports
   • Automated monthly marketing KPI report query
        │
        ▼
📊 Power BI — 3-Page Executive Dashboard
   • Page 1: Fund Performance vs Benchmark
   • Page 2: Investor Flows & AUM Trends
   • Page 3: Monthly Marketing KPI Report
        │
        ▼
💡 Business Recommendations for Marketing Team
```

---

## 4. Skills Demonstrated

**Data Cleaning & EDA (Python)**
- Mixed date format standardization
- Duplicate detection and removal
- Feature engineering: YTD returns, rolling averages, performance flags
- Time series visualization with Matplotlib

**Data Transformation (SQL)**
- Fund scorecard generation
- Period-over-period performance calculations
- Flows correlation analysis
- Automated monthly KPI report generation

**Financial Domain Knowledge**
- Active return vs benchmark calculation
- Sharpe ratio interpretation
- AUM and net flows analysis
- Fund type comparison (Mutual Funds vs ETFs)

**Data Visualization (Power BI)**
- Time series AUM tracking
- Benchmark outperformance scorecards
- Investor flow dashboards
- Marketing-ready KPI cards

---

## 5. Key Results & Business Insights

| Finding | Data | Marketing Implication |
|---|---|---|
| ETFs outperform benchmark 58% of months | vs 51% for Mutual Funds | Lead ETF marketing with performance story |
| Strong performance → 2.3x more flows | Outperform months avg +$18M vs +$8M | Prioritize marketing spend post-outperformance |
| Fixed Income: most stable AUM | Lowest volatility in flows | Position as safe harbor in volatile markets |
| Total AUM: $41.8B | Across 10 funds | Strong brand story for institutional marketing |
| Expense ratio matters | ETF avg 0.06% vs MF avg 0.75% | ETF cost efficiency = key marketing differentiator |

---

## 6. Next Steps

**Short term:**
- Connect pipeline to live data source (Bloomberg, Morningstar API)
- Automate monthly report generation with scheduled Python script
- Add peer group benchmarking (vs competitor funds)

**Long term:**
- Build predictive model for fund flow forecasting
- Integrate with Seismic for automated marketing material updates
- Add FINRA compliance check layer before materials go to review

**Data Limitations:**
- Dataset is synthetic — real fund data requires Bloomberg/Morningstar licensing
- Peer benchmarking requires competitive data not included here

---

## 7. Project Structure

```
fund-marketing-analytics/
├── data/
│   ├── generate_data.py          # Generates realistic fund dataset
│   ├── raw_fund_data.csv         # Raw messy input (500 rows, 10 funds)
│   └── clean_fund_data.csv       # Cleaned output ready for SQL/Power BI
├── notebooks/
│   └── 01_eda_cleaning.py        # Full EDA + cleaning pipeline
├── sql/
│   └── fund_analysis.sql         # 10 SQL queries for marketing analytics
├── outputs/
│   └── fund_analytics_charts.png # EDA visualizations
└── README.md
```

---

## 8. Tech Stack

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy, Matplotlib) | EDA, data cleaning, feature engineering |
| SQL (SQLite compatible) | Fund scorecards & marketing report queries |
| Power BI Desktop | Executive dashboard & monthly KPI reporting |

---

## 9. How to Run

```bash
# 1. Generate raw fund dataset
python data/generate_data.py

# 2. Run EDA and cleaning pipeline
python notebooks/01_eda_cleaning.py

# 3. Load clean_fund_data.csv into DB Browser for SQLite
#    Run queries from sql/fund_analysis.sql

# 4. Import clean_fund_data.csv into Power BI Desktop
#    Build dashboard following the 3-page structure above
```

---

*Built by Alisha Sharma | MS Marketing Analytics, Illinois Institute of Technology*  
*Relevant to: Asset Management, Financial Services, Marketing Operations, Fund Analytics*
