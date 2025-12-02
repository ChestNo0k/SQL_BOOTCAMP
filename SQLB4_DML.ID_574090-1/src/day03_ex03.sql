-- ex03
SELECT pizzeria_name
FROM (
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    JOIN person ON person.id = pv.person_id 
    WHERE person.gender = 'male'
    EXCEPT ALL 
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    JOIN person ON person.id = pv.person_id 
    WHERE person.gender = 'female'
) AS male_more
UNION ALL
SELECT pizzeria_name
FROM (
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    JOIN person ON person.id = pv.person_id 
    WHERE person.gender = 'female'
    EXCEPT ALL 
    SELECT pz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    JOIN person ON person.id = pv.person_id 
    WHERE person.gender = 'male'
) AS female_more
ORDER BY pizzeria_name;
