-- SQL Day 2 - Task 4: Indexes and Safe Queries

-- 1. Create big_orders table
CREATE TABLE big_orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    amount NUMERIC,
    order_data TEXT
);

-- 2. Fill with 200000 rows using generate_series
INSERT INTO big_orders (customer_id, amount, order_data)
SELECT
    (random() * 1000)::INT,
    (random() * 5000)::INT,
    repeat('x', 500) -- large text column for Bonus
FROM generate_series(1, 200000);

-- 3. BEFORE Index - Run this
EXPLAIN ANALYZE
SELECT * FROM big_orders WHERE customer_id = 42;

-- Expected: Seq Scan, ~40 ms
-- Reason: Index illadhaala full table ah scan pannum

-- 4. Create Index
CREATE INDEX idx_big_orders_customer_id ON big_orders(customer_id);

-- 5. AFTER Index - Same query thirumba run pannu
EXPLAIN ANALYZE
SELECT * FROM big_orders WHERE customer_id = 42;

-- Expected: Index Scan, ~0.1 ms
-- Reason: Direct ah poi eduthurum, super fast!

-- BONUS: SELECT * vs SELECT 2 columns
EXPLAIN ANALYZE SELECT * FROM big_orders WHERE customer_id = 42;
EXPLAIN ANALYZE SELECT id, customer_id FROM big_orders WHERE customer_id = 42;
-- SELECT * slower because large text column (order_data) ah yum thookitu varum
