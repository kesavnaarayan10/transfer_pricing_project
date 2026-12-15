# Transfer Pricing Benchmarking Memo
**Company (Tested Party):** Apex Tech India Pvt. Ltd.  
**Period:** FY 2023–24 to FY 2025–26 (3-Year Weighted Average)  
**Indian Tax Rules:** Section 92C of the Income-tax Act, 1961 (Rules 10B, 10CA, and 81)  
**Method Used:** Transactional Net Margin Method (TNMM)  
**Profit Metric (PLI):** Operating Profit / Total Operating Cost (`OP/TC`)

---

## 1. Objective & Final Conclusion
Apex Tech India provides routine software development services to its foreign parent group on a cost-plus basis. In FY 2025–26, it earned **₹100.00 Cr** in revenue against **₹92.00 Cr** in operating costs, giving an operating profit of **₹8.00 Cr** (**8.70%** `OP/TC` margin).

To check whether **8.70%** is a fair ("arm's length") profit margin under Indian tax law, I compared Apex Tech India against **11 similar independent Indian IT companies**:

* **Fair Market Range (35th–65th Percentile, Working Capital Adjusted):** **14.87% to 21.86%**
* **Market Median (50th Percentile):** **19.06%**
* **Result:** Apex Tech India's **8.70%** margin is below the **14.87%** minimum cutoff, so it is **not at arm's length**.
* **Tax Adjustment Needed:** Under Indian Rule 10CA, when a company falls outside the 35th–65th percentile range, its profit is adjusted to the **50th percentile Median (19.06%)**. That creates a **10.36% margin gap** (`19.06% - 8.70%`), resulting in an upward taxable income adjustment of **₹9.53 Cr** (`10.36% × ₹92.00 Cr`).

---

## 2. How Comparable Companies Were Selected (SQL & Excel)
I started with **16 listed Indian IT-Software companies** (48 standalone annual filings across 3 years) and applied four standard filters to keep only true peers:

| Step | Filter Applied | Why It Matters | Rejected | Remaining |
| :--- | :--- | :--- | :---: | :---: |
| **0** | Starting IT-Software List | Standalone company filings extracted | 0 | **16** |
| **1** | Turnover: `₹50 Cr – ₹5,000 Cr` | Removes giants (*TCS, Infosys, Wipro*) whose massive size gives them unfair scale advantages | 3 | **13** |
| **2** | Loss Years: `< 2` out of 3 years | Removes *63 Moons* (lost money in 2 straight years due to abnormal business distress) | 1 | **12** |
| **3** | R&D Spending: `<= 3.0%` of sales | Removes *Newgen Software* (~10% R&D) because it builds proprietary software products rather than routine IT services | 1 | **11** |

---

## 3. Working Capital Adjustment (Excel)
Companies that wait longer to collect customer payments (receivables) tie up extra cash and usually charge higher prices to cover that financing cost. To make a fair comparison, I adjusted each peer's margin for working capital differences against Apex Tech India (`7.61%` Net WC/Cost) using a **9.00%** interest rate:

| Rule 10CA Percentile | Before Working Capital Adj. | After Working Capital Adj. |
| :--- | :---: | :---: |
| **35th Percentile (Floor)** | 16.02% | **14.87%** |
| **50th Percentile (Median / Target)** | 20.86% | **19.06%** |
| **65th Percentile (Ceiling)** | 22.83% | **21.86%** |

---

## 4. Statistical Checks (R)
I ran two checks in R on the final 11 companies to confirm the benchmark range is reliable:
* **Company Size Check (OLS Regression):** Comparing company size (`log_revenue`) against profit margin gave **$p = 0.996$** and **$R^2 = 0.0000$**. This confirms that company size no longer skews profit margins inside our ₹50–5,000 Cr peer group.
* **Outlier Check (IQR Method):** All 11 peers fall inside the normal statistical range (`-2.75% to 42.67%`), proving that no extreme outliers distort the median.
