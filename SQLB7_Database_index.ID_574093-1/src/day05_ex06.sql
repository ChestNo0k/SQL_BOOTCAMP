-- ex06

DROP INDEX IF EXISTS idx_1;
-- Without index
EXPLAIN ANALYZE
SELECT
  m.pizza_name AS pizza_name,
  max(pz.rating) OVER (
    PARTITION BY pz.rating
    ORDER BY pz.rating
    ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
  ) AS k
FROM menu m
JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1, 2;

-- With index
CREATE INDEX idx_1 ON pizzeria(rating);
SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT
  m.pizza_name AS pizza_name,
  max(pz.rating) OVER (
    PARTITION BY pz.rating
    ORDER BY pz.rating
    ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
  ) AS k
FROM menu m
JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1, 2;
RESET enable_seqscan;