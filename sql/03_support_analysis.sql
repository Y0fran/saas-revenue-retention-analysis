/*
PROJECT: SaaS Revenue & Customer Retention Analysis
ANALYSIS: Support Analysis
DATABASE: saas_analytics
SCHEMA: raw

PURPOSE:
Analyze customer support activity and investigate
its potential relationship with subscription churn.

BUSINESS QUESTION:
Does customer support experience have a relationship
with subscription churn?

ANALYSIS OBJECTIVES:
1. Analyze support ticket volume.
2. Evaluate ticket resolution performance.
3. Examine customer satisfaction.
4. Compare support patterns across subscription statuses.
5. Identify potential customer retention risks.
*/


-- =====================================================
-- 01. SUPPORT TICKET DISTRIBUTION BY CATEGORY
-- Business Question:
-- Which support categories generate the highest
-- volume of support tickets?
-- =====================================================
SELECT
    sup.category,
    COUNT(*) AS total_tickets
FROM support_tickets AS sup

GROUP BY sup.category
ORDER BY total_tickets DESC;

-- =====================================================
-- 02. SUPPORT TICKET DISTRIBUTION BY PRIORITY
-- Business Question:
-- Which support priorities generate the highest
-- volume of support tickets?
-- =====================================================

SELECT
    sup.priority,
    COUNT(*) AS total_tickets
FROM support_tickets AS sup
GROUP BY sup.priority
ORDER BY total_tickets DESC;

-- =====================================================
-- 03. AVERAGE TICKET RESOLUTION TIME BY PRIORITY
-- Business Question:
-- How does ticket resolution time vary across
-- different support priority levels?
-- =====================================================

SELECT
    COUNT(*) AS total_tickets,
    COUNT(sup.resolution_hours) AS tickets_with_resolution_time,
    COUNT(*) - COUNT(sup.resolution_hours) AS null_resolution_time
FROM support_tickets AS sup;

SELECT
    sup.priority,
    COUNT(*) AS total_tickets,
    COUNT(sup.resolution_hours) AS tickets_with_resolution_time,
    ROUND(AVG(sup.resolution_hours),2) AS average_resolution_time
FROM support_tickets AS sup
GROUP BY sup.priority
ORDER BY average_resolution_time DESC;

-- =====================================================
-- 04. CUSTOMER SATISFACTION BY SUPPORT PRIORITY
-- Business Question:
-- How does customer satisfaction vary across
-- different support priority levels?
-- =====================================================

SELECT
    COUNT(*) AS total_tickets,
    COUNT(sup.satisfaction_score) AS total_satisfaccion_registrada,
    COUNT(*) - COUNT(sup.satisfaction_score) AS diferencia
FROM support_tickets AS sup;


SELECT
    sup.priority,
    COUNT(*) AS total_tickets,
    COUNT(sup.satisfaction_score) AS total_satisfaccion_registrada,
    ROUND(
        AVG(
            sup.satisfaction_score
        )
        ,2
    ) AS satisfaccion_promedio
FROM support_tickets AS sup

GROUP BY sup.priority
ORDER BY satisfaccion_promedio DESC;

-- =====================================================
-- 05. CUSTOMER SATISFACTION SCORE DISTRIBUTION
-- Business Question:
-- How are customer satisfaction scores distributed
-- across different support priority levels?
-- =====================================================

SELECT
    sup.priority,
    sup.satisfaction_score,
    COUNT(*) AS total_tickets
FROM support_tickets AS sup
WHERE sup.satisfaction_score IS NOT NULL
GROUP BY sup.priority,sup.satisfaction_score
ORDER BY total_tickets DESC; 

-- =====================================================
-- 06. LOW SATISFACTION RATE BY SUPPORT PRIORITY
-- Business Question:
-- What percentage of customer satisfaction ratings
-- are low (1 or 2) across different support priorities?
-- =====================================================

SELECT
    sup.priority,
    COUNT(sup.satisfaction_score) AS total_valoraciones,
    COUNT(*) FILTER (
        WHERE sup.satisfaction_score IN (1.0, 2.0)
    ) AS total_valoraciones_bajas,

    ROUND(
        ( 100.0 * COUNT(*) FILTER (
                WHERE sup.satisfaction_score IN (1.0, 2.0)
            )
        )
        /
        COUNT(sup.satisfaction_score),
        2
    ) AS porcentaje_valoraciones_bajas

FROM support_tickets AS sup
GROUP BY sup.priority
ORDER BY porcentaje_valoraciones_bajas DESC;

-- =====================================================
-- 07. SUPPORT TICKETS BY SUBSCRIPTION STATUS
-- Business Question:
-- How does support ticket activity differ across
-- customers with different subscription statuses?
-- =====================================================

SELECT
    sub.status,
    COUNT(*) AS total_tickets,
    COUNT(DISTINCT sub.account_id) AS total_cuentas_por_tickets

FROM subscriptions AS sub
JOIN support_tickets AS sup
    ON sub.account_id = sup.account_id
GROUP BY sub.status
ORDER BY total_cuentas_por_tickets DESC;

-- =====================================================
-- 08. AVERAGE SUPPORT TICKETS PER ACCOUNT BY STATUS
-- Business Question:
-- How many support tickets does each account generate
-- on average across different subscription statuses?
-- =====================================================

SELECT
    sub.status,
    COUNT(DISTINCT sub.account_id) AS total_cuentas_por_tickets,
    COUNT(*) AS total_tickets,
    ROUND(
        
        (COUNT(sup.ticket_id) * 1.0)
        /
        NULLIF(
            COUNT(DISTINCT sub.account_id),
            0 
        ),
        2
    ) AS promedio_tickets_cuenta

FROM subscriptions AS sub
JOIN support_tickets AS sup
    ON sub.account_id = sup.account_id
GROUP BY sub.status;

-- =====================================================
-- 09. CUSTOMER SATISFACTION BY SUBSCRIPTION STATUS
-- Business Question:
-- How does customer satisfaction differ across
-- different subscription statuses?
-- =====================================================

SELECT
    sub.status,
    COUNT(DISTINCT sub.account_id) AS total_cuentas_por_tickets,
    COUNT(sup.satisfaction_score) AS total_tickets_con_satisfaccion,
    ROUND(
        AVG(sup.satisfaction_score),
        2
    ) AS satisfaccion_promedio
FROM subscriptions AS sub
JOIN support_tickets AS sup
    ON sub.account_id = sup.account_id
GROUP BY sub.status
ORDER BY satisfaccion_promedio DESC;

-- =====================================================
-- 10. LOW SATISFACTION RATE BY SUBSCRIPTION STATUS
-- Business Question:
-- What percentage of customer satisfaction ratings
-- are low (1 or 2) across subscription statuses?
-- =====================================================

SELECT
    sub.status,
    COUNT(sup.satisfaction_score) AS total_valoraciones,
    COUNT(*) FILTER (
        WHERE sup.satisfaction_score IN (1.0, 2.0)
    ) AS total_valoraciones_bajas,
    
    ROUND(
        ( 100.0 * COUNT(*) FILTER (
                WHERE sup.satisfaction_score IN (1.0, 2.0)
            )
        )
        /
        NULLIF(COUNT(sup.satisfaction_score), 0),
        2
    ) AS porcentaje_valoraciones_bajas

FROM subscriptions AS sub
JOIN support_tickets AS sup
    ON sub.account_id = sup.account_id
GROUP BY sub.status
ORDER BY porcentaje_valoraciones_bajas DESC;

-- =====================================================
-- 11. SUPPORT TICKET CATEGORIES BY SUBSCRIPTION STATUS
-- Business Question:
-- Which support categories generate the most tickets
-- across different subscription statuses?
-- =====================================================

SELECT
    sub.status,
    sup.category,
    COUNT(sup.ticket_id) AS total_tickets,
    COUNT(DISTINCT sup.account_id) AS total_cuentas_por_tickets
FROM subscriptions AS sub
JOIN support_tickets AS sup
    ON sup.account_id = sub.account_id
GROUP BY sub.status, sup.category
ORDER BY sub.status, total_tickets DESC;