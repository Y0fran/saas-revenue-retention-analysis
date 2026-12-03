# Support Analysis — Findings & Business Insights

## 1. Executive Summary

This analysis evaluates customer support activity and its potential relationship with customer satisfaction and subscription status.

The dataset contains 6,946 support tickets across four subscription statuses: active, churned, past_due, and trialing.

The main findings identify past_due accounts as the segment with the weakest customer satisfaction indicators. Churned accounts also show a less favorable satisfaction profile than active accounts.

These findings highlight potential customer experience risks and opportunities to improve support operations. However, the analysis does not establish a causal relationship between support experience and customer churn.

## 2. Analysis Overview

The analysis covers the following areas:

- Support ticket volume by category and priority.
- Average ticket resolution time.
- Customer satisfaction and rating distribution.
- Low satisfaction rates.
- Support activity across subscription statuses.
- Average tickets per account.
- Support categories across subscription statuses.

## 3. Key Findings

### 3.1 Support Activity

- A total of 6,946 support tickets were analyzed.
- Integrations (1,675) and Bug Report (1,402) are the highest-volume categories, representing approximately 44.2% of all tickets.
- Normal and Low priority tickets account for approximately 77.6% of support activity.
- Low-priority tickets have the longest average resolution time (135.89 hours), while Urgent tickets have the shortest (6.67 hours).
- 123 tickets have no recorded resolution time.

**Business insight:** Integrations and Bug Report represent important areas for further product and support investigation. Resolution times also vary considerably across priority levels.

### 3.2 Customer Satisfaction

- 4,654 tickets have a recorded satisfaction score; 2,292 have no recorded score.
- Low and Normal priority tickets have the highest average satisfaction (4.04).
- High and Urgent priority tickets have slightly lower averages (3.94 and 3.95).
- Urgent tickets have the highest low satisfaction rate by priority (15.87%), followed by High (14.86%).

**Business insight:** Higher-priority support requests show a greater proportion of low satisfaction ratings. This suggests an opportunity to investigate the handling of critical support cases.

### 3.3 Support Activity by Subscription Status

| Subscription Status | Tickets | Accounts with Tickets | Average Tickets per Account |
|---|---:|---:|---:|
| Active | 6,143 | 707 | 8.69 |
| Churned | 632 | 115 | 5.50 |
| Past Due | 167 | 24 | 6.96 |
| Trialing | 4 | 4 | 1.00 |

**Business insight:** Active accounts generate the highest average ticket volume per account. Therefore, support frequency alone is not sufficient to identify customers at risk of churn.

### 3.4 Customer Satisfaction by Subscription Status

| Subscription Status | Average Satisfaction | Low Satisfaction Rate |
|---|---:|---:|
| Active | 4.05 | 11.04% |
| Churned | 3.79 | 16.83% |
| Past Due | 3.65 | 20.35% |
| Trialing | 4.00 | 0.00% |

Low satisfaction is defined as a score of 1 or 2.

**Key observations:**

- Past_due accounts have the lowest average satisfaction and the highest proportion of low ratings.
- Churned accounts also show a higher proportion of low ratings than active accounts.
- Trialing results are based on only two recorded ratings and are not sufficient for meaningful conclusions.

**Business insight:** Past_due accounts represent the most concerning segment from a customer satisfaction perspective. Their experience deserves further investigation.

### 3.5 Support Categories by Subscription Status

- Active and churned accounts generate the highest ticket volume in Integrations.
- Past_due accounts generate the highest ticket volume in Bug Report.
- Billing represents 118 tickets across 62 churned accounts and 28 tickets across 10 past_due accounts.

**Business insight:** Support category patterns differ across subscription statuses. Billing is worth investigating, particularly among churned and past_due accounts, but the available evidence does not establish billing issues as the cause of churn or payment difficulties.

## 4. Business Recommendations

Based on the observed patterns, the following actions deserve further investigation:

1. **Review past_due customer experience:** Investigate low satisfaction ratings, recurring support issues, and interactions related to payment difficulties.

2. **Investigate churned accounts:** Examine support interactions and satisfaction patterns to identify recurring issues that may be associated with customer departure.

3. **Review high-volume support categories:** Investigate recurring Integrations and Bug Report tickets to identify potential product improvements.

4. **Evaluate critical ticket handling:** Review High and Urgent priority cases to understand why they have a greater proportion of low satisfaction ratings.

These recommendations are investigation priorities, not proven solutions or causal conclusions.

## 5. Methodological Limitations

- **Synthetic dataset:** Results do not represent verified real-world company performance.
- **Subscription status snapshot:** The dataset does not provide a complete historical subscription timeline.
- **No causal attribution:** Observed relationships do not establish that support activity or satisfaction causes churn.
- **Missing satisfaction scores:** 2,292 tickets have no recorded satisfaction score. Satisfaction metrics use only available ratings.
- **Different denominators:** Account counts, ticket counts, and satisfaction ratings represent different populations.
- **Support activity averages:** Average tickets per account include only accounts that generated at least one ticket.
- **Limited trialing sample:** Trialing results are based on very few accounts and ratings.
- **No SLA targets:** Resolution times cannot establish SLA compliance.
- **Limited temporal information:** The dataset cannot establish whether support issues occurred before or after subscription cancellation.

## 6. Conclusion

The Support Analysis identifies meaningful differences in customer support activity and satisfaction across subscription statuses.

Past_due accounts show the weakest satisfaction indicators, while churned accounts also have a less favorable satisfaction profile than active accounts.

Integrations and Bug Report are the highest-volume support categories, highlighting potential opportunities for product and support process improvements.

The results provide a foundation for further investigation into customer experience and retention risks.

The next stage will focus on **Revenue Analysis**, examining recurring revenue performance and the financial contribution of subscription plans.

---

**Project:** SaaS Revenue & Customer Retention Analysis  
**Analysis:** Support Analysis  
**Database:** PostgreSQL  
**Schema:** raw  
**Dataset:** B2B SaaS Subscription Analytics (Synthetic Data)