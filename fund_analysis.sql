-- ============================================================
-- Fund Marketing Analytics — SQL Transformation & Analysis
-- Company: Apex Asset Management (fictional)
-- Author: Alisha Sharma
-- ============================================================

-- ============================================================
-- STEP 1: CREATE TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS fund_performance (
    fund_id                 TEXT,
    fund_name               TEXT,
    fund_type               TEXT,
    asset_class             TEXT,
    benchmark_name          TEXT,
    expense_ratio           REAL,
    date                    DATE,
    year                    INTEGER,
    month                   INTEGER,
    quarter                 TEXT,
    monthly_return_pct      REAL,
    benchmark_return_pct    REAL,
    active_return_pct       REAL,
    aum_millions            REAL,
    net_flows_millions      REAL,
    sharpe_ratio            REAL,
    ytd_return_pct          REAL,
    rolling_3m_return       REAL,
    rolling_12m_return      REAL,
    outperformed_benchmark  INTEGER,
    positive_flows          INTEGER,
    aum_tier                TEXT
);

-- ============================================================
-- STEP 2: OVERALL PERFORMANCE SUMMARY
-- (Used for executive KPI cards in Power BI)
-- ============================================================

SELECT
    COUNT(DISTINCT fund_id)                                     AS total_funds,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum_millions,
    ROUND(SUM(CASE WHEN date = (SELECT MAX(date) FROM fund_performance)
              THEN aum_millions ELSE 0 END), 0)                AS latest_total_aum,
    ROUND(AVG(monthly_return_pct), 3)                          AS avg_monthly_return,
    ROUND(AVG(benchmark_return_pct), 3)                        AS avg_benchmark_return,
    ROUND(AVG(active_return_pct), 3)                           AS avg_active_return,
    ROUND(AVG(outperformed_benchmark) * 100, 1)                AS outperformance_rate_pct,
    ROUND(SUM(net_flows_millions), 0)                          AS total_net_flows
FROM fund_performance;

-- ============================================================
-- STEP 3: FUND TYPE COMPARISON (Mutual Fund vs ETF)
-- ============================================================

SELECT
    fund_type,
    COUNT(DISTINCT fund_id)                                     AS num_funds,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum,
    ROUND(AVG(monthly_return_pct), 3)                          AS avg_monthly_return,
    ROUND(AVG(benchmark_return_pct), 3)                        AS avg_benchmark_return,
    ROUND(AVG(active_return_pct), 3)                           AS avg_active_return,
    ROUND(AVG(outperformed_benchmark) * 100, 1)                AS outperformance_rate_pct,
    ROUND(SUM(net_flows_millions), 0)                          AS total_net_flows,
    ROUND(AVG(expense_ratio), 4)                               AS avg_expense_ratio
FROM fund_performance
GROUP BY fund_type
ORDER BY avg_aum DESC;

-- ============================================================
-- STEP 4: INDIVIDUAL FUND SCORECARD
-- (Marketing team uses this for fund fact sheets)
-- ============================================================

SELECT
    fund_name,
    fund_type,
    asset_class,
    benchmark_name,
    expense_ratio,
    ROUND(AVG(monthly_return_pct), 3)                          AS avg_monthly_return,
    ROUND(AVG(benchmark_return_pct), 3)                        AS avg_benchmark_return,
    ROUND(AVG(active_return_pct), 3)                           AS avg_active_return,
    ROUND(AVG(outperformed_benchmark) * 100, 1)                AS outperformance_rate_pct,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum,
    ROUND(SUM(net_flows_millions), 0)                          AS total_net_flows,
    ROUND(AVG(sharpe_ratio), 3)                                AS avg_sharpe_ratio,
    CASE
        WHEN AVG(active_return_pct) > 0.2 THEN 'Strong Outperformer'
        WHEN AVG(active_return_pct) > 0   THEN 'Slight Outperformer'
        WHEN AVG(active_return_pct) > -0.2 THEN 'Slight Underperformer'
        ELSE 'Underperformer'
    END                                                         AS performance_rating
FROM fund_performance
GROUP BY fund_name, fund_type, asset_class, benchmark_name, expense_ratio
ORDER BY avg_active_return DESC;

-- ============================================================
-- STEP 5: QUARTERLY PERFORMANCE TREND
-- (For quarterly marketing reports)
-- ============================================================

SELECT
    year,
    quarter,
    fund_type,
    ROUND(AVG(monthly_return_pct), 3)                          AS avg_quarterly_return,
    ROUND(AVG(benchmark_return_pct), 3)                        AS avg_benchmark_return,
    ROUND(SUM(net_flows_millions), 0)                          AS quarterly_net_flows,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum
FROM fund_performance
GROUP BY year, quarter, fund_type
ORDER BY year, quarter, fund_type;

-- ============================================================
-- STEP 6: FUND FLOWS ANALYSIS
-- (Investor behavior — which funds attract/lose money)
-- ============================================================

SELECT
    fund_name,
    fund_type,
    ROUND(SUM(net_flows_millions), 0)                          AS total_net_flows,
    ROUND(AVG(net_flows_millions), 1)                          AS avg_monthly_flows,
    SUM(CASE WHEN net_flows_millions > 0 THEN 1 ELSE 0 END)   AS months_positive_flows,
    SUM(CASE WHEN net_flows_millions < 0 THEN 1 ELSE 0 END)   AS months_negative_flows,
    ROUND(AVG(CASE WHEN outperformed_benchmark = 1
              THEN net_flows_millions END), 1)                  AS avg_flows_when_outperforming,
    ROUND(AVG(CASE WHEN outperformed_benchmark = 0
              THEN net_flows_millions END), 1)                  AS avg_flows_when_underperforming
FROM fund_performance
GROUP BY fund_name, fund_type
ORDER BY total_net_flows DESC;

-- ============================================================
-- STEP 7: ANNUAL PERFORMANCE SUMMARY
-- (For annual report and marketing materials)
-- ============================================================

SELECT
    year,
    fund_name,
    fund_type,
    ROUND(SUM(monthly_return_pct), 2)                          AS annual_return_pct,
    ROUND(SUM(benchmark_return_pct), 2)                        AS annual_benchmark_return,
    ROUND(SUM(monthly_return_pct) - SUM(benchmark_return_pct), 2) AS annual_active_return,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum,
    ROUND(SUM(net_flows_millions), 0)                          AS annual_net_flows
FROM fund_performance
GROUP BY year, fund_name, fund_type
ORDER BY year DESC, annual_active_return DESC;

-- ============================================================
-- STEP 8: ASSET CLASS PERFORMANCE RANKING
-- (For marketing positioning and competitive analysis)
-- ============================================================

SELECT
    asset_class,
    COUNT(DISTINCT fund_id)                                     AS num_funds,
    ROUND(AVG(monthly_return_pct), 3)                          AS avg_return,
    ROUND(AVG(active_return_pct), 3)                           AS avg_active_return,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum,
    ROUND(SUM(net_flows_millions), 0)                          AS total_flows
FROM fund_performance
GROUP BY asset_class
ORDER BY avg_active_return DESC;

-- ============================================================
-- STEP 9: MONTHLY MARKETING KPI REPORT
-- (Auto-generated monthly update for marketing team)
-- ============================================================

SELECT
    fp.fund_name,
    fp.fund_type,
    fp.asset_class,
    fp.date                                                     AS report_month,
    ROUND(fp.monthly_return_pct, 3)                            AS monthly_return,
    ROUND(fp.benchmark_return_pct, 3)                          AS benchmark_return,
    ROUND(fp.active_return_pct, 3)                             AS active_return,
    CASE WHEN fp.outperformed_benchmark = 1 THEN 'Yes' ELSE 'No' END AS beat_benchmark,
    ROUND(fp.ytd_return_pct, 2)                                AS ytd_return,
    ROUND(fp.aum_millions, 0)                                  AS current_aum,
    ROUND(fp.net_flows_millions, 1)                            AS monthly_flows,
    ROUND(fp.sharpe_ratio, 3)                                  AS sharpe_ratio
FROM fund_performance fp
WHERE fp.date = (SELECT MAX(date) FROM fund_performance)
ORDER BY fp.active_return_pct DESC;

-- ============================================================
-- STEP 10: CORRELATION — PERFORMANCE VS FLOWS
-- (Does performance drive investor flows?)
-- ============================================================

SELECT
    CASE
        WHEN active_return_pct > 1    THEN 'Strong Outperform (>1%)'
        WHEN active_return_pct > 0    THEN 'Slight Outperform (0-1%)'
        WHEN active_return_pct > -1   THEN 'Slight Underperform (-1-0%)'
        ELSE 'Strong Underperform (<-1%)'
    END                                                         AS performance_bucket,
    COUNT(*)                                                    AS months,
    ROUND(AVG(net_flows_millions), 1)                          AS avg_net_flows,
    ROUND(AVG(aum_millions), 0)                                AS avg_aum
FROM fund_performance
GROUP BY performance_bucket
ORDER BY avg_net_flows DESC;
