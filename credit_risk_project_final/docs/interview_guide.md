# Credit Risk Project Interview Guide

## 60-Second HR Version

In this project, I analyzed a credit card portfolio to identify key risk drivers and high-risk customer segments.

I used SQL to calculate metrics such as default rate, borrower distribution, credit utilization, debt-to-income ratio, late payments, and expected loss using PD, LGD, and EAD.

The analysis showed that income alone was not a strong predictor of default risk. However, behavioral indicators such as high utilization, high DTI, and repeated late payments were much stronger early warning signals.

Based on these insights, I defined a high-risk segment that had significantly higher default rates and expected loss compared with the rest of the portfolio. I then built a Power BI dashboard to visualize these patterns and support credit risk monitoring and decision-making.

## Technical Version

This project simulates a credit risk workflow used by financial institutions. I started with portfolio-level KPIs to understand the overall risk profile, then analyzed risk drivers such as credit score, income, DTI, credit utilization, and payment behavior.

I calculated default rates by segment and then extended the analysis to expected loss using PD, LGD, and EAD. This allowed me to evaluate not only default probability but also financial impact.

The most important finding was that behavioral variables were more predictive than income alone. High utilization, high DTI, and multiple late payments created a clearly higher-risk segment. This segment represented a small portion of the portfolio but showed higher default probability and expected loss.

## Key Interview Points

### Why did you start with portfolio overview?

The portfolio overview provides a baseline understanding of overall risk before performing deeper segmentation analysis.

### Why analyze credit score?

Credit score is a standard credit risk indicator. The analysis validated that lower score segments have higher default rates.

### Why analyze income and DTI together?

Income alone does not fully explain risk. DTI captures financial pressure by comparing debt burden against income.

### Why calculate Expected Loss?

Default rate only shows probability. Expected Loss combines probability, loss severity, and exposure to estimate financial impact.

### Why define a high-risk segment?

High-risk segmentation helps identify customers who may require closer monitoring, credit limit review, or early intervention.

## Strong Closing Statement

This project shows that credit risk analysis should not rely on a single variable. A stronger approach combines borrower behavior, financial stress indicators, and expected loss metrics to support risk monitoring and decision-making.
