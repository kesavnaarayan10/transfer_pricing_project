
WITH company_summary AS (
    SELECT 
        company_id,
        company_name,
        segment,
        ROUND(AVG(CAST(revenue AS REAL)), 2) AS avg_3yr_revenue,
        SUM(CASE WHEN CAST(operating_profit AS REAL) < 0 THEN 1 ELSE 0 END) AS loss_years,
        ROUND(AVG(CAST(rnd_expenses AS REAL) / NULLIF(CAST(revenue AS REAL), 0)), 4) AS avg_rnd_intensity,
        -- 3-Year Weighted Average OP/TC (Indian Rule 10CA / Rule 81 standard)
        ROUND(SUM(CAST(operating_profit AS REAL)) / NULLIF(SUM(CAST(operating_cost AS REAL)), 0), 4) AS weighted_optc
    FROM raw_financials_clean
    GROUP BY company_id, company_name, segment
),
screening_matrix AS (
    SELECT 
        company_id,
        company_name,
        segment,
        avg_3yr_revenue,
        loss_years,
        ROUND(avg_rnd_intensity * 100, 2) AS rnd_pct_of_rev,
        ROUND(weighted_optc * 100, 2) AS weighted_optc_pct,
        CASE 
            WHEN segment != 'IT-SOFTWARE' THEN 'Reject: Functional Dissimilarity'
            WHEN avg_3yr_revenue < 50 OR avg_3yr_revenue > 5000 THEN 'Reject: Turnover Filter (<50 Cr or >5000 Cr)'
            WHEN loss_years >= 2 THEN 'Reject: Persistent Loss Maker'
            WHEN avg_rnd_intensity > 0.03 THEN 'Reject: High R&D / IP Owner (>3%)'
            ELSE 'Accept'
        END AS screening_status
    FROM company_summary
)
SELECT * 
FROM screening_matrix
ORDER BY 
    CASE WHEN screening_status = 'Accept' THEN 0 ELSE 1 END,
    company_id;