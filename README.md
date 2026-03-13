# 📈 Fund Marketing Analytics Dashboard
### Apex Asset Management — Mutual Fund & ETF Performance Intelligence

**Analytics pipeline:** Raw fund data → SQL transformation → Excel reporting → Power BI executive dashboard

---

## 1. Executive Summary

**Business Problem:** Apex Asset Management's marketing team manually updates fund fact sheets, quarterly reports, and performance materials across 10 funds every month — a time-consuming process prone to errors. Leadership needs an automated, reliable pipeline that tracks fund performance vs benchmarks, monitors investor flows, and generates marketing-ready outputs.

**Solution:** Built an end-to-end analytics pipeline that processes raw monthly fund performance data, automates key calculations (YTD returns, rolling metrics, active return vs benchmark), and surfaces insights through a professional Excel report and Power BI dashboard used by the marketing and product strategy teams.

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
Raw Monthly Fund Data (481 rows, 10 funds, Jan 2021 – Dec 2024)
        │
        ▼
🗄️ SQL — Transformation & Marketing Reports
   • 10 analytical queries covering fund scorecards,
     quarterly trends, flows analysis, and monthly KPI reports
   • Automated monthly marketing KPI report query
   • Fund type comparison: Mutual Funds vs ETFs
        │
        ▼
📊 Excel — 4-Tab Professional Report (Fund_Marketing_Report.xlsx)
   • Tab 1: Executive Dashboard — KPI cards + fund scorecard
   • Tab 2: Monthly KPI Report — all periods with performance flags
   • Tab 3: Fund Flows Analysis — investor behavior correlation
   • Tab 4: Annual Summary — year-over-year pivot table
        │
        ▼
📈 Power BI — 3-Page Executive Dashboard
   • Page 1: Fund Performance vs Benchmark
   • Page 2: Investor Flows & AUM Trends
   • Page 3: Monthly Marketing KPI Report
        │
        ▼
💡 Business Recommendations for Marketing Team
```

---

## 4. Skills Demonstrated

**Data Analysis (SQL)**
- Fund scorecard generation
- Period-over-period performance calculations
- Flows correlation analysis
- Automated monthly KPI report generation
- Benchmark outperformance tracking

**Excel Reporting**
- 4-tab professional report with conditional formatting
- Color-coded KPI cards and performance indicators
- Fund flows analysis with business insight callouts
- Year-over-year annual summary pivot table

**Financial Domain Knowledge**
- Active return vs benchmark calculation
- Sharpe ratio interpretation
- AUM and net flows analysis
- Fund type comparison (Mutual Funds vs ETFs)
- Expense ratio analysis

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
- Automate monthly report generation with scheduled SQL scripts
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
├── sql/
│   └── fund_analysis.sql              # 10 SQL queries for marketing analytics
├── outputs/
│   └── Fund_Marketing_Report.xlsx     # 4-tab professional Excel report
└── README.md
```

---

## 8. Tech Stack

| Tool | Purpose |
|---|---|
| SQL (SQLite compatible) | Fund scorecards & marketing report queries |
| Excel | 4-tab professional marketing report |
| Power BI Desktop | Executive dashboard & monthly KPI reporting |

---

## 9. How to Run

```
1. Open fund_analysis.sql in DB Browser for SQLite
   → Run queries against your fund performance data

2. Open Fund_Marketing_Report.xlsx in Excel
   → Review 4-tab report: Dashboard, Monthly KPI, Flows Analysis, Annual Summary

3. Import data into Power BI Desktop
   → Build 3-page dashboard following methodology above
```

---

*Built by Alisha Sharma | MS Marketing Analytics, Illinois Institute of Technology*  
*Relevant to: Asset Management, Financial Services, Marketing Operations, Fund Analytics*


