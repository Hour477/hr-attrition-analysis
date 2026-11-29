




select * from hr_attrition

--How many employees left, and what is the overall attrition rate?
SELECT
    COUNT(*)                                  AS employees,
    SUM(AttritionFlag)                        AS left_count,
    ROUND(AVG(AttritionFlag * 1.0) * 100, 1)  AS attrition_rate
FROM hr_attrition;

--What is the attrition rate by job role? 30+
SELECT
    JobRole,
    COUNT(*)                                  AS employees,
    SUM(AttritionFlag)                        AS left_count,
    ROUND(AVG(AttritionFlag * 1.0) * 100, 1)  AS attrition_rate
FROM hr_attrition
GROUP BY JobRole
HAVING COUNT(*) >= 30
ORDER BY attrition_rate DESC;

--Which tenure groups have attrition above the company average?
WITH company AS (
    SELECT AVG(AttritionFlag * 1.0) AS avg_rate
    FROM hr_attrition
)
SELECT
    h.TenureGroup,
    COUNT(*)                                    AS employees,
    ROUND(AVG(h.AttritionFlag * 1.0) * 100, 1)  AS attrition_rate,
    CASE
        WHEN AVG(h.AttritionFlag * 1.0) > c.avg_rate THEN 'Above average'
        ELSE 'Below average'
    END                                         AS vs_company
FROM hr_attrition h
CROSS JOIN company c
GROUP BY h.TenureGroup, c.avg_rate
ORDER BY attrition_rate DESC;

--Among new employees, does overtime affect attrition?
SELECT
    OverTime,
    COUNT(*)                                  AS employees,
    SUM(AttritionFlag)                        AS left_count,
    ROUND(AVG(AttritionFlag * 1.0) * 100, 1)  AS attrition_rate
FROM hr_attrition
WHERE IsNewEmployee = 1
GROUP BY OverTime;

--What is the attrition rate for each risk group?
SELECT
    CASE
        WHEN IsNewEmployee = 1 AND OverTime = 1 AND Age <= 35 THEN '1. High risk'
        WHEN IsNewEmployee = 1                                     THEN '2. New employee'
        ELSE '3. Other'
    END                                       AS risk_group,
    COUNT(*)                                  AS employees,
    SUM(AttritionFlag)                        AS left_count,
    ROUND(AVG(AttritionFlag * 1.0) * 100, 1)  AS attrition_rate
FROM hr_attrition
GROUP BY
    CASE
        WHEN IsNewEmployee = 1 AND OverTime = 1 AND Age <= 35 THEN '1. High risk'
        WHEN IsNewEmployee = 1                                     THEN '2. New employee'
        ELSE '3. Other'
    END
ORDER BY risk_group;


--What share of all leavers comes from each job role?
SELECT
    JobRole,
    SUM(AttritionFlag)  AS left_count,
    ROUND(SUM(AttritionFlag) * 100.0 / SUM(SUM(AttritionFlag)) OVER (), 1)  AS share_of_all_leavers
FROM hr_attrition
GROUP BY JobRole
ORDER BY left_count DESC;



