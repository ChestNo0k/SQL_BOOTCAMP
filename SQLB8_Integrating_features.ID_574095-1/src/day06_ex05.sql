-- ex05
COMMENT ON TABLE person_discounts IS 'Stores personal discount percentages for customers at specific pizzerias';

COMMENT ON COLUMN person_discounts.id IS 'Primary key, unique identifier for each discount record';
COMMENT ON COLUMN person_discounts.person_id IS 'Foreign key reference to person table, identifies the customer';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Foreign key reference to pizzeria table, identifies the pizzeria';
COMMENT ON COLUMN person_discounts.discount IS 'Discount percentage value (0-100) applied to customer orders at the pizzeria';
