# Credit Card Risk Analysis Dashboard

## Project Overview

This project analyzes a credit card portfolio to identify key credit risk drivers, estimate expected loss, and segment high-risk borrowers. The analysis was completed using **MySQL** for data aggregation and risk metric calculation, and **Power BI** for dashboard visualization.

The project simulates a simplified portfolio risk analysis workflow used by financial institutions: portfolio overview, risk driver analysis, expected loss estimation, early warning signal detection, and high-risk customer segmentation.

## Business Objectives

The analysis focuses on the following objectives:

- Evaluate the overall risk profile of the credit card portfolio
- Measure the overall default rate and portfolio quality
- Analyze credit risk across different credit score segments
- Examine how credit utilization affects borrower default behavior
- Compare default rates across income groups
- Analyze borrower repayment behavior through late payment patterns
- Assess financial stress indicators such as debt-to-income ratio
- Identify potential high-risk borrower segments
- Detect early warning signals for credit risk monitoring
- Simulate portfolio risk analysis workflows used by financial institutions

## Tools Used

- **MySQL**: data aggregation, segmentation, PD/LGD/EAD/Expected Loss calculation
- **Power BI**: dashboard creation and visual analysis
- **CSV**: source dataset and exported analytical outputs

## Dataset

The dataset contains 50,000 credit card client records with fields such as:

- customer ID
- age
- income
- credit score
- credit limit
- credit card balance
- credit utilization
- late payments
- debt-to-income ratio
- default flag

## Methodology

### 1. Portfolio Overview

The first step was to create a high-level summary of the portfolio, including total clients, average income, average credit score, overall default rate, and high-risk customer metrics.

This provides the baseline for deeper segmentation analysis.

### 2. Credit Score Analysis

Credit score was analyzed across four segments: Poor, Fair, Good, and Excellent. The analysis showed a strong inverse relationship between credit score and default rate. Borrowers with lower credit scores had significantly higher default rates, confirming that credit score is a strong credit risk indicator.

### 3. Payment Behavior Analysis

Late payment behavior was analyzed as an early warning signal. The analysis showed that borrowers with more late payments generally have higher default rates and higher expected loss. This supports the use of repayment behavior as a monitoring variable.

### 4. Credit Utilization Analysis

Credit utilization was one of the strongest risk drivers. Higher utilization groups showed higher PD, higher LGD, and significantly higher expected loss. This indicates that borrowers using a larger share of their available credit are more financially stressed.

### 5. Income and DTI Analysis

Income alone did not strongly differentiate default risk. However, when combined with debt-to-income ratio, higher DTI consistently showed higher risk across income groups. This suggests that financial pressure is more important than income level alone.

### 6. Expected Loss Estimation

Expected Loss was calculated using:

```text
Expected Loss = PD × LGD × EAD
```

Where:

- **PD** = Probability of Default
- **LGD** = Loss Given Default
- **EAD** = Exposure at Default

This allowed the analysis to move beyond default probability and quantify potential financial impact.

### 7. High-Risk Segmentation

A high-risk segment was defined using multiple early warning indicators:

- credit utilization > 0.60
- debt-to-income ratio > 0.35
- late payments >= 2

This segment represented a small portion of the portfolio but showed a significantly higher default rate and expected loss compared with other customers.

## Key Insights

- Credit score has a clear inverse relationship with default risk.
- Income alone is not a strong risk differentiator in this dataset.
- DTI better captures repayment pressure than income alone.
- Credit utilization is a strong driver of expected loss.
- Late payments are effective early warning signals for credit risk monitoring.
- High-risk customers can be identified more effectively by combining utilization, DTI, and repayment behavior.

## Dashboard Pages

The Power BI dashboard includes:

1. **Portfolio Overview**  
   High-level portfolio KPIs and high-risk summary.

2. **Credit Score Analysis**  
   Default rate, utilization, balance, and credit limit by credit score segment.

3. **Payment Behavior Analysis**  
   Default rate and borrower distribution by late payment behavior.

4. **Income and DTI Analysis**  
   Heatmaps and grouped analysis showing default rate and expected loss by income and DTI.

5. **Expected Loss Analysis**  
   PD, LGD, EAD, and expected loss comparison across key risk dimensions.

6. **High-Risk Segmentation**  
   High-risk customer profile, default rate comparison, and expected loss impact.

## Interview Summary

This project demonstrates how SQL and Power BI can be used to analyze credit risk, detect early warning signals, and identify high-risk customers. The analysis moves from descriptive portfolio summary to deeper risk segmentation and expected loss estimation, simulating a simplified credit risk workflow used by financial institutions.

A concise interview explanation:

> In this project, I analyzed a credit card portfolio to identify key credit risk drivers and high-risk customer segments. I used SQL to calculate default rates, borrower distributions, PD, LGD, EAD, and expected loss, then built a Power BI dashboard to visualize the results. I found that income alone was not a strong predictor of default, while behavioral factors such as high utilization, high DTI, and late payments were much stronger early warning signals. Based on these insights, I defined a high-risk segment that showed significantly higher default rates and expected loss compared with the rest of the portfolio.

## Repository Structure

```text
credit-risk-project/
│
├── README.md
├── sql/
│   └── credit_risk_analysis.sql
├── data/
│   └── credit_card_clients.csv
├── dashboard/
│   └── credit_risk_dashboard.pbip
└── docs/
    └── interview_guide.md
```

## Notes

This project is designed for portfolio demonstration and interview discussion. The expected loss calculation uses available fields as proxies for credit risk modeling concepts.
