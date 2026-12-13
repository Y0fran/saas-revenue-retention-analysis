/*
PROJECT: SaaS Revenue & Customer Retention Analysis
ANALYSIS: Revenue Analysis
DATABASE: saas_analytics
SCHEMA: raw

PURPOSE:
Analyze recurring revenue distribution and identify
the subscription plans and customer segments that
contribute most to company revenue.

BUSINESS QUESTION:
How is the company generating recurring revenue,
and which customer segments contribute most to it?
*/

-- =====================================================
-- 01. REVENUE CONTRIBUTION BY SUBSCRIPTION PLAN
-- Business Question:
-- Which subscription plans contribute the most
-- to the company's active recurring revenue?
-- =====================================================

SELECT
    ac.plan,
    SUM(sub.mrr) AS total_mrr,
    ROUND(
        (100.0 * SUM((sub.mrr)))
        /
        NULLIF(
            SUM(
                SUM(sub.mrr) 
            )OVER(),
            0
        ),
        2
    ) AS procentaje_contribucion,
    ROUND(
        AVG(sub.mrr),
        2
    ) AS promedio_mrr

FROM accounts AS ac
JOIN subscriptions AS sub
    ON sub.account_id = ac.account_id
WHERE sub.status = 'active'
GROUP BY ac.plan
ORDER BY ac.plan, total_mrr DESC;

-- =====================================================
-- 02. REVENUE DISTRIBUTION BY INDUSTRY
-- Business Question:
-- Which industries contribute the most
-- to the company's active recurring revenue?
-- =====================================================

SELECT
    ac.industry,
    COUNT(DISTINCT ac.account_id) AS total_cuentas_activas,
    SUM(sub.mrr) AS total_mrr_activo,
    ROUND(
        (100.0 * SUM(sub.mrr))
        /
        NULLIF(
            SUM(SUM(sub.mrr)) OVER(),
            0
        ),
        2
    ) AS procentaje_contribucion_activa,
    ROUND(
        SUM(sub.mrr)
        /
        COUNT(DISTINCT ac.account_id),
        2
    ) AS promedio_contribuciones_activas
FROM accounts AS ac
JOIN subscriptions AS sub
    ON sub.account_id = ac.account_id
WHERE sub.status='active'
GROUP BY ac.industry
ORDER BY procentaje_contribucion_activa DESC;

-- =====================================================
-- 03. REVENUE DISTRIBUTION BY COUNTRY
-- Business Question:
-- Which countries contribute the most
-- to the company's active recurring revenue?
-- =====================================================

SELECT
    ac.country,
    COUNT(DISTINCT ac.account_id) AS total_cuentas_activas,
    ROUND(
        SUM(sub.mrr),
        2
    ) AS total_mrr_activo,
    ROUND(
        (100.0 * SUM(sub.mrr))
        /
        NULLIF(
            SUM(SUM(sub.mrr)) OVER(),
            0
        ),
        2
    ) AS procentaje_contribucion_activa,
    ROUND(
        SUM(sub.mrr)
        /
        COUNT(DISTINCT ac.account_id),
        2
    ) AS promedio_mrr_por_cuenta_activa
FROM accounts AS ac
JOIN subscriptions AS sub
    ON sub.account_id = ac.account_id
WHERE sub.status = 'active'
GROUP BY ac.country
ORDER BY procentaje_contribucion_activa DESC;

-- =====================================================
-- 04. REVENUE DISTRIBUTION BY COMPANY SIZE
-- Business Question:
-- How does company size influence the contribution
-- to the company's active recurring revenue?
-- =====================================================

SELECT
    CASE
        WHEN ac.employee_count < 10 THEN 'Micro'
        WHEN ac.employee_count < 50 THEN 'Small'
        WHEN ac.employee_count < 250 THEN 'Medium'
        ELSE 'Large'
    END AS tamaño_de_empresa,
    COUNT(DISTINCT ac.account_id) AS total_active_accounts,
    ROUND(
        SUM(sub.mrr),
        2
    ) AS total_mrr_activo,
    ROUND(
        (100.0 * SUM(sub.mrr))
        /
        NULLIF(
            SUM(SUM(sub.mrr)) OVER(),
            0
        ),
        2
    ) AS procentaje_contribucion_activa,
    ROUND(
        SUM(sub.mrr)
        /
        COUNT(DISTINCT ac.account_id),
        2
    ) AS promedio_mrr_por_cuenta_activa
FROM accounts AS ac
JOIN subscriptions AS sub
    ON ac.account_id = sub.account_id
WHERE sub.status = 'active'
GROUP BY tamaño_de_empresa
ORDER BY MIN(ac.employee_count);

-- =====================================================
-- 05. CUSTOMER REVENUE CONCENTRATION
-- Business Question:
-- How dependent is the company's active recurring
-- revenue on its highest-revenue customers?
-- =====================================================

SELECT
    ac.account_id,
    ac.company_name,
    SUM(sub.mrr) AS account_mrr,
    ROUND(
        (SUM(sub.mrr) * 100.0)
        /
        NULLIF(
            SUM(SUM(sub.mrr)) OVER(),
            0
        ),
        2
    ) AS active_mrr_contribution_percentage,
    ROUND(
        (100.0 * SUM(SUM(sub.mrr)) OVER(
            ORDER BY SUM(sub.mrr) DESC, ac.account_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ))
        /
        NULLIF(
            SUM(SUM(sub.mrr)) OVER(),
            0
        ),
        2
    ) AS cumulative_mrr_contribution_percentage
FROM accounts AS ac
JOIN subscriptions AS sub
    ON sub.account_id = ac.account_id
WHERE sub.status = 'active'
GROUP BY 
    ac.account_id,
    ac.company_name
ORDER BY account_mrr DESC LIMIT 10;