# Transfer Pricing Benchmarking & Econometric Validation Study 

An end-to-end **Transfer Pricing (TNMM) Benchmarking & Financial Compliance Study** evaluating the arm's length profitability of a captive Indian IT software services entity (*Apex Tech India Pvt. Ltd.*) across **FY 2023–24 to FY 2025–26** under **Section 92C of the Indian Income-tax Act** and **Rules 10B, 10CA, and 81**.

---

## Key Results at a Glance
* **Tested Party Actual Margin (`OP/TC`):** **8.70%** (Operating Profit ₹8.00 Cr / Operating Cost ₹92.00 Cr)
* **Comparable Search Universe:** 16 listed Indian IT-Software firms (48 entity-years) screened down to **11 accepted peers**
* **Unadjusted Arm's Length Range (35th–65th Percentile):** **16.02% – 22.83%** (Median: **20.86%**)
* **WCA-Adjusted Arm's Length Range (35th–65th Percentile):** **14.87% – 21.86%** (Median: **19.06%**)
* **Primary Transfer Pricing Adjustment:** **₹9.53 Cr** upward adjustment to the WCA Median (`19.06% - 8.70% = 10.36% × ₹92 Cr`)
* **Econometric Scale Validation (`R` OLS):** Slope = `-0.017`, `p = 0.996`, `R² = 0.0000` (confirms zero residual size distortion)

---

## Repository Structure

```text
├── data/
│   └── raw_financials_clean.csv        # 48-row standalone financial dataset (FY-24 to FY-26)
├── sql/
│   ├── screening.sql             # SQLite / ANSI SQL quantitative screening & Accept/Reject query
│   └── screening_results.csv           # Exported 16-company screening output (11 Accept, 5 Reject)
├── excel/
│   └── TP_Benchmarking_dashboard.xlsx      # 4-tab dynamic model (Dashboard, Raw Data, Screening Matrix, WCA & Rule 10CA)
├── r markdown/
│   ├── Econometric_Validationrmd.Rmd      # R Markdown script (dplyr screening, OLS scale check, IQR boxplot)
│   └── Econometric_Validation.pdf      # Knitted R statistical report & diagnostic plots
├── docs/
│   └── TP_Documentation_Memo.md        # Formal Transfer Pricing compliance & findings memorandum
└── README.md
```

---

## Tech Stack & Methodology
* **SQL (SQLite):** Multi-year aggregation (`SUM`, `AVG`, `CASE WHEN` CTEs) to automate turnover, persistent loss, and R&D intensity screening.
* **Microsoft Excel:** Dynamic modeling (`SUMIFS`, `AVERAGEIF`, `COUNTIFS`, `PERCENTILE`, `IFS`), Working Capital Adjustments (`WC/TC` differential at 9.00% PLR), conditional formatting, and executive dashboarding.
* **R & R Markdown (`dplyr`, `stats`):** Econometric validation testing firm scale bias via Ordinary Least Squares (`lm()`) and Tukey IQR outlier boundaries (`quantile()`, `boxplot()`).

---

## How to Reproduce
1. **SQL Screening:** Import `data/raw_financials_clean.csv` into DB Browser for SQLite (with *Column names in first line* checked) and execute `sql/01_tp_screening.sql`.
2. **Excel Financial Model:** Open `excel/TP_Benchmarking_Model.xlsx` to inspect interactive screening thresholds (`Accept_Reject_Matrix`), peer-by-peer WCA adjustments (`PLI_and_WCA_Model`), and summary KPIs (`Executive_Dashboard`).
3. **R Econometric Report:** Open `r_analysis/Econometric_Validation.Rmd` in RStudio, update the `read.csv()` path to `../data/raw_financials_clean.csv`, and click **Knit**.
