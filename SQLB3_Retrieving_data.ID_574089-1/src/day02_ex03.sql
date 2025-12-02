-- ex03

WITH cte AS (
    SELECT gs.date::date AS missing_date
    FROM generate_series('2022-01-01'::date, '2022-01-10'::date, 
    '1 day'::interval) AS gs(date)
)
SELECT cte.missing_date as missing_date FROM cte 
LEFT JOIN person_visits pv1 ON missing_date = pv1.visit_date AND pv1.person_id = 1
LEFT JOIN person_visits pv2 ON missing_date = pv2.visit_date AND pv2.person_id = 2
WHERE pv1.person_id IS NULL AND pv2.person_id IS NULL
ORDER BY missing_date;
