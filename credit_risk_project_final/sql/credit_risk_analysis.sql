/* =========================================================
   CREDIT CARD RISK ANALYSIS PROJECT
   Database: credit_card_risk
   Main Table: credit_card_clients

   Project Objectives:
   1. Evaluate the overall risk profile of the credit card portfolio
   2. Measure overall default rate and portfolio quality
   3. Analyze credit risk across credit score segments
   4. Examine how credit utilization affects default behavior
   5. Compare default rates across income groups
   6. Analyze repayment behavior through late payment patterns
   7. Assess financial stress indicators such as DTI
   8. Identify high-risk borrower segments
   9. Detect early warning signals for credit risk monitoring
   10. Simulate portfolio risk workflows used by financial institutions
   ========================================================= */

USE credit_card_risk;

/* =========================================================
   0. PREVIEW DATA
   ========================================================= */

SELECT *
FROM credit_card_clients
LIMIT 10;

SELECT
    COUNT(*) AS total_rows
FROM credit_card_clients;


/* =========================================================
   1. PORTFOLIO OVERVIEW
   Objective:
   - Evaluate the overall portfolio risk profile
   - Measure default rate and portfolio quality
   ========================================================= */

SELECT
    COUNT(*) AS total_clients,
    ROUND(AVG(income), 0) AS avg_income,
    ROUND(AVG(credit_score), 2) AS avg_credit_score,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct,
    ROUND(AVG(credit_limit), 0) AS avg_credit_limit,
    ROUND(AVG(credit_card_balance), 0) AS avg_credit_card_balance,
    ROUND(AVG(credit_utilization) * 100, 2) AS avg_utilization_pct,
    ROUND(AVG(debt_to_income), 2) AS avg_dti,
    ROUND(AVG(late_payments), 2) AS avg_late_payments
FROM credit_card_clients;


/* =========================================================
   2. CREDIT SCORE VS DEFAULT RATE
   Objective:
   - Analyze default risk across credit score segments
   ========================================================= */

SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END AS credit_segment,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END
) t
ORDER BY
    CASE credit_segment
        WHEN 'Poor' THEN 1
        WHEN 'Fair' THEN 2
        WHEN 'Good' THEN 3
        WHEN 'Excellent' THEN 4
    END;


/* =========================================================
   3. CREDIT SCORE DRIVER ANALYSIS
   Objective:
   - Analyze how credit score relates to balance, credit limit,
     income, utilization, and default behavior
   ========================================================= */

/* 3A. Credit Score vs Balance */
SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END AS credit_segment,
        COUNT(*) AS borrowers,
        ROUND(AVG(credit_card_balance), 0) AS avg_credit_card_balance
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END
) t
ORDER BY
    CASE credit_segment
        WHEN 'Poor' THEN 1
        WHEN 'Fair' THEN 2
        WHEN 'Good' THEN 3
        WHEN 'Excellent' THEN 4
    END;

/* 3B. Credit Score vs Credit Limit */
SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END AS credit_segment,
        COUNT(*) AS borrowers,
        ROUND(AVG(credit_limit), 0) AS avg_credit_limit
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END
) t
ORDER BY
    CASE credit_segment
        WHEN 'Poor' THEN 1
        WHEN 'Fair' THEN 2
        WHEN 'Good' THEN 3
        WHEN 'Excellent' THEN 4
    END;

/* 3C. Credit Score vs Income */
SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END AS credit_segment,
        COUNT(*) AS borrowers,
        ROUND(AVG(income), 0) AS avg_income
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END
) t
ORDER BY
    CASE credit_segment
        WHEN 'Poor' THEN 1
        WHEN 'Fair' THEN 2
        WHEN 'Good' THEN 3
        WHEN 'Excellent' THEN 4
    END;

/* 3D. Credit Score vs Utilization and Default Rate */
SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END AS credit_segment,
        COUNT(*) AS borrowers,
        ROUND(AVG(credit_utilization) * 100, 2) AS avg_utilization_pct,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_score < 600 THEN 'Poor'
            WHEN credit_score BETWEEN 600 AND 700 THEN 'Fair'
            WHEN credit_score BETWEEN 701 AND 750 THEN 'Good'
            ELSE 'Excellent'
        END
) t
ORDER BY
    CASE credit_segment
        WHEN 'Poor' THEN 1
        WHEN 'Fair' THEN 2
        WHEN 'Good' THEN 3
        WHEN 'Excellent' THEN 4
    END;


/* =========================================================
   4. CREDIT UTILIZATION ANALYSIS
   Objective:
   - Examine how utilization affects borrower default behavior
   ========================================================= */

SELECT *
FROM (
    SELECT
        CASE
            WHEN credit_utilization < 0.3 THEN 'Low Util'
            WHEN credit_utilization BETWEEN 0.3 AND 0.7 THEN 'Medium Util'
            ELSE 'High Util'
        END AS utilization_group,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_utilization < 0.3 THEN 'Low Util'
            WHEN credit_utilization BETWEEN 0.3 AND 0.7 THEN 'Medium Util'
            ELSE 'High Util'
        END
) t
ORDER BY
    CASE utilization_group
        WHEN 'Low Util' THEN 1
        WHEN 'Medium Util' THEN 2
        WHEN 'High Util' THEN 3
    END;


/* =========================================================
   5. INCOME ANALYSIS
   Objective:
   - Compare default rates across income groups
   ========================================================= */

SELECT *
FROM (
    SELECT
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END AS income_group,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END
) t
ORDER BY
    CASE income_group
        WHEN 'Low Income' THEN 1
        WHEN 'Middle Income' THEN 2
        WHEN 'High Income' THEN 3
    END;


/* =========================================================
   6. PAYMENT BEHAVIOR ANALYSIS
   Objective:
   - Analyze repayment behavior using late payment patterns
   ========================================================= */

/* 6A. Detailed late payment analysis */
SELECT
    late_payments,
    COUNT(*) AS borrowers,
    SUM(default_flag) AS defaults,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
FROM credit_card_clients
GROUP BY late_payments
ORDER BY late_payments;

/* 6B. Grouped late payment analysis */
SELECT *
FROM (
    SELECT
        CASE
            WHEN late_payments = 0 THEN 'No Late'
            WHEN late_payments = 1 THEN '1 Late'
            WHEN late_payments = 2 THEN '2 Late'
            ELSE '3+ Late'
        END AS late_group,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN late_payments = 0 THEN 'No Late'
            WHEN late_payments = 1 THEN '1 Late'
            WHEN late_payments = 2 THEN '2 Late'
            ELSE '3+ Late'
        END
) t
ORDER BY
    CASE late_group
        WHEN 'No Late' THEN 1
        WHEN '1 Late' THEN 2
        WHEN '2 Late' THEN 3
        WHEN '3+ Late' THEN 4
    END;

/* 6C. Payment behavior summary */
SELECT
    ROUND(AVG(late_payments), 2) AS avg_late_payments,
    SUM(CASE WHEN late_payments >= 3 THEN 1 ELSE 0 END) AS borrowers_3plus_late,
    ROUND(SUM(CASE WHEN late_payments >= 3 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS pct_3plus_late_clients,
    ROUND(AVG(default_flag) * 100, 2) AS overall_default_rate,
    COUNT(*) AS total_clients
FROM credit_card_clients;


/* =========================================================
   7. DTI ANALYSIS
   Objective:
   - Assess financial stress through debt-to-income ratio
   ========================================================= */

SELECT *
FROM (
    SELECT
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END AS dti_group,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END
) t
ORDER BY
    CASE dti_group
        WHEN 'Low DTI' THEN 1
        WHEN 'Medium DTI' THEN 2
        WHEN 'High DTI' THEN 3
    END;


/* =========================================================
   8. INCOME + DTI CROSS ANALYSIS
   Objective:
   - Understand how income and financial stress jointly affect risk
   ========================================================= */

SELECT *
FROM (
    SELECT
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END AS income_group,
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END AS dti_group,
        COUNT(*) AS borrowers,
        SUM(default_flag) AS defaults,
        ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END,
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END
) t
ORDER BY
    CASE income_group
        WHEN 'Low Income' THEN 1
        WHEN 'Middle Income' THEN 2
        WHEN 'High Income' THEN 3
    END,
    CASE dti_group
        WHEN 'High DTI' THEN 1
        WHEN 'Medium DTI' THEN 2
        WHEN 'Low DTI' THEN 3
    END;


/* =========================================================
   9. EXPECTED LOSS ANALYSIS
   Objective:
   - Simulate risk analysis workflows using PD, LGD, EAD, and EL
   ========================================================= */

/* 9A. Expected Loss by Income */
SELECT
    income_group,
    borrowers,
    PD,
    LGD,
    EAD,
    ROUND(PD * LGD * EAD, 2) AS Expected_Loss
FROM (
    SELECT
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END AS income_group,
        COUNT(*) AS borrowers,
        AVG(default_flag) AS PD,
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) AS LGD,
        AVG(credit_limit) AS EAD
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END
) t
ORDER BY
    CASE income_group
        WHEN 'Low Income' THEN 1
        WHEN 'Middle Income' THEN 2
        WHEN 'High Income' THEN 3
    END;

/* 9B. Expected Loss by Late Payments */
SELECT
    late_group,
    borrowers,
    PD,
    LGD,
    EAD,
    ROUND(PD * LGD * EAD, 2) AS Expected_Loss
FROM (
    SELECT
        CASE
            WHEN late_payments = 0 THEN 'No Late'
            WHEN late_payments = 1 THEN '1 Late'
            WHEN late_payments = 2 THEN '2 Late'
            ELSE '3+ Late'
        END AS late_group,
        COUNT(*) AS borrowers,
        AVG(default_flag) AS PD,
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) AS LGD,
        AVG(credit_limit) AS EAD
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN late_payments = 0 THEN 'No Late'
            WHEN late_payments = 1 THEN '1 Late'
            WHEN late_payments = 2 THEN '2 Late'
            ELSE '3+ Late'
        END
) t
ORDER BY
    CASE late_group
        WHEN 'No Late' THEN 1
        WHEN '1 Late' THEN 2
        WHEN '2 Late' THEN 3
        WHEN '3+ Late' THEN 4
    END;

/* 9C. Expected Loss by Credit Utilization */
SELECT
    utilization_group,
    borrowers,
    PD,
    LGD,
    EAD,
    ROUND(PD * LGD * EAD, 2) AS Expected_Loss
FROM (
    SELECT
        CASE
            WHEN credit_utilization < 0.3 THEN 'Low Util'
            WHEN credit_utilization BETWEEN 0.3 AND 0.7 THEN 'Medium Util'
            ELSE 'High Util'
        END AS utilization_group,
        COUNT(*) AS borrowers,
        AVG(default_flag) AS PD,
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) AS LGD,
        AVG(credit_limit) AS EAD
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN credit_utilization < 0.3 THEN 'Low Util'
            WHEN credit_utilization BETWEEN 0.3 AND 0.7 THEN 'Medium Util'
            ELSE 'High Util'
        END
) t
ORDER BY
    CASE utilization_group
        WHEN 'Low Util' THEN 1
        WHEN 'Medium Util' THEN 2
        WHEN 'High Util' THEN 3
    END;

/* 9D. Expected Loss by Income + DTI */
SELECT
    income_group,
    dti_group,
    borrowers,
    PD,
    LGD,
    EAD,
    ROUND(PD * LGD * EAD, 2) AS Expected_Loss
FROM (
    SELECT
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END AS income_group,
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END AS dti_group,
        COUNT(*) AS borrowers,
        AVG(default_flag) AS PD,
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) AS LGD,
        AVG(credit_limit) AS EAD
    FROM credit_card_clients
    GROUP BY
        CASE
            WHEN income < 40000 THEN 'Low Income'
            WHEN income BETWEEN 40000 AND 70000 THEN 'Middle Income'
            ELSE 'High Income'
        END,
        CASE
            WHEN debt_to_income < 0.2 THEN 'Low DTI'
            WHEN debt_to_income BETWEEN 0.2 AND 0.4 THEN 'Medium DTI'
            ELSE 'High DTI'
        END
) t
ORDER BY
    CASE income_group
        WHEN 'Low Income' THEN 1
        WHEN 'Middle Income' THEN 2
        WHEN 'High Income' THEN 3
    END,
    CASE dti_group
        WHEN 'High DTI' THEN 1
        WHEN 'Medium DTI' THEN 2
        WHEN 'Low DTI' THEN 3
    END;


/* =========================================================
   10. HIGH-RISK SEGMENTATION
   Objective:
   - Identify high-risk borrower segments
   - Detect early warning signals for credit monitoring
   ========================================================= */

/* 10A. High-risk customer list */
SELECT
    customer_id,
    income,
    credit_score,
    credit_utilization,
    debt_to_income,
    late_payments,
    credit_limit,
    credit_card_balance,
    default_flag
FROM credit_card_clients
WHERE credit_utilization > 0.6
  AND debt_to_income > 0.35
  AND late_payments >= 2
ORDER BY credit_utilization DESC, debt_to_income DESC, late_payments DESC;

/* 10B. High-risk summary */
SELECT
    COUNT(*) AS high_risk_clients,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM credit_card_clients), 2) AS pct_of_portfolio,
    ROUND(AVG(default_flag), 4) AS PD,
    ROUND(AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END), 4) AS LGD,
    ROUND(AVG(credit_limit), 2) AS EAD,
    ROUND(
        AVG(default_flag) *
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) *
        AVG(credit_limit),
        2
    ) AS Expected_Loss
FROM credit_card_clients
WHERE credit_utilization > 0.6
  AND debt_to_income > 0.35
  AND late_payments >= 2;

/* 10C. High Risk vs Others */
SELECT
    CASE
        WHEN credit_utilization > 0.6
         AND debt_to_income > 0.35
         AND late_payments >= 2
        THEN 'High Risk'
        ELSE 'Others'
    END AS segment,
    COUNT(*) AS borrowers,
    SUM(default_flag) AS defaults,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_pct,
    ROUND(AVG(credit_score), 0) AS average_credit_score,
    ROUND(AVG(credit_utilization) * 100, 2) AS avg_utilization_pct,
    ROUND(AVG(debt_to_income), 2) AS avg_DTI,
    ROUND(AVG(late_payments), 2) AS avg_late_payments
FROM credit_card_clients
GROUP BY segment;

/* 10D. High Risk vs Others Expected Loss */
SELECT
    CASE
        WHEN credit_utilization > 0.6
         AND debt_to_income > 0.35
         AND late_payments >= 2
        THEN 'High Risk'
        ELSE 'Others'
    END AS segment,
    COUNT(*) AS borrowers,
    ROUND(AVG(default_flag), 4) AS PD,
    ROUND(AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END), 4) AS LGD,
    ROUND(AVG(credit_limit), 2) AS EAD,
    ROUND(
        AVG(default_flag) *
        AVG(CASE WHEN default_flag = 1 THEN credit_card_balance / NULLIF(credit_limit, 0) ELSE NULL END) *
        AVG(credit_limit),
        2
    ) AS Expected_Loss
FROM credit_card_clients
GROUP BY segment;
