
USE logistics_db;

-- DAY 07 - SET 01 - TASK 01
-- Logistics Shipment Analysis

-- Query 1: Display shipments with customer and carrier names
SELECT
    s.shipment_id,
    c.customer_name,
    cr.carrier_name,
    s.shipping_cost
FROM shipments s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
INNER JOIN carriers cr
    ON s.carrier_id = cr.carrier_id;


-- Query 2: Find shipments delayed by more than 2 days
SELECT
    s.shipment_id,
    cr.carrier_name,
    s.expected_delivery,
    s.actual_delivery,
    DATEDIFF(s.actual_delivery, s.expected_delivery) AS delay_days
FROM shipments s
INNER JOIN carriers cr
    ON s.carrier_id = cr.carrier_id
WHERE DATEDIFF(s.actual_delivery, s.expected_delivery) > 2;


-- Query 3: Display shipment details with origin and destination hubs
SELECT
    s.shipment_id,
    h1.hub_name AS origin_hub,
    h2.hub_name AS destination_hub
FROM shipments s
INNER JOIN hubs h1
    ON s.origin_hub_id = h1.hub_id
INNER JOIN hubs h2
    ON s.destination_hub_id = h2.hub_id;


-- Query 4: Find customers who have not made any shipments
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN shipments s
    ON c.customer_id = s.customer_id
WHERE s.shipment_id IS NULL;


-- Query 5: Find hubs with no outbound shipments
SELECT
    h.hub_id,
    h.hub_name
FROM hubs h
LEFT JOIN shipments s
    ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;


-- Query 6: Display all hubs and their outbound shipments
SELECT
    h.hub_name,
    s.shipment_id
FROM hubs h
LEFT JOIN shipments s
    ON h.hub_id = s.origin_hub_id;


-- Query 7: Display all carriers and their shipments
SELECT
    cr.carrier_name,
    s.shipment_id,
    s.shipping_cost
FROM shipments s
RIGHT JOIN carriers cr
    ON s.carrier_id = cr.carrier_id;


-- Query 8: Display all customers and their shipment details
SELECT
    c.customer_name,
    s.shipment_id,
    s.shipping_cost
FROM shipments s
RIGHT JOIN customers c
    ON s.customer_id = c.customer_id;


-- Query 9: Display employees with their supervisors
SELECT
    e.employee_name AS employee,
    sup.employee_name AS supervisor
FROM employees e
LEFT JOIN employees sup
    ON e.supervisor_id = sup.employee_id;


-- Query 10: Display delivery events with shipment and carrier details
SELECT
    d.event_id,
    d.event_description,
    s.shipment_id,
    cr.carrier_name
FROM delivery_events d
INNER JOIN shipments s
    ON d.shipment_id = s.shipment_id
INNER JOIN carriers cr
    ON s.carrier_id = cr.carrier_id;



-- DAY 07 - SET 01 - TASK 02
-- Subqueries using IN, EXISTS, ANY and ALL

-- Query 1: Find customers who shipped to every hub
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT h.hub_id
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT s.shipment_id
        FROM shipments s
        WHERE s.customer_id = c.customer_id
          AND s.destination_hub_id = h.hub_id
    )
);


-- Query 2: Find customers who shipped to at least one hub
SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM shipments
);


-- Query 3: Find carriers whose average delay is above
-- the overall average delay
SELECT
    cr.carrier_id,
    cr.carrier_name,
    AVG(DATEDIFF(s.actual_delivery, s.expected_delivery)) AS avg_delay
FROM carriers cr
INNER JOIN shipments s
    ON cr.carrier_id = s.carrier_id
GROUP BY cr.carrier_id, cr.carrier_name
HAVING AVG(DATEDIFF(s.actual_delivery, s.expected_delivery)) >
(
    SELECT AVG(DATEDIFF(actual_delivery, expected_delivery))
    FROM shipments
);


-- Query 4: Find shipments with shipping cost greater than
-- ANY shipment handled by carrier 1
SELECT
    shipment_id,
    shipping_cost
FROM shipments
WHERE shipping_cost > ANY (
    SELECT shipping_cost
    FROM shipments
    WHERE carrier_id = 1
);


-- Query 5: Find shipments with shipping cost greater than
-- ALL shipments handled by carrier 1
SELECT
    shipment_id,
    shipping_cost
FROM shipments
WHERE shipping_cost > ALL (
    SELECT shipping_cost
    FROM shipments
    WHERE carrier_id = 1
);



-- DAY 07 - SET 01 - TASK 03
-- Rewrite Subqueries as Joins

-- Query 1: Using IN subquery
-- Find customers who have made shipments

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM shipments
);


-- Rewritten using INNER JOIN
SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN shipments s
    ON c.customer_id = s.customer_id;


-- Query 2: Using EXISTS subquery
-- Find carriers that have handled shipments

SELECT
    carrier_id,
    carrier_name
FROM carriers cr
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.carrier_id = cr.carrier_id
);


-- Rewritten using INNER JOIN
SELECT DISTINCT
    cr.carrier_id,
    cr.carrier_name
FROM carriers cr
INNER JOIN shipments s
    ON cr.carrier_id = s.carrier_id;



-- DAY 07 - SET 01 - TASK 04
-- Second Highest Shipping Cost Per Hub

SELECT
    h.hub_id,
    h.hub_name,
    (
        SELECT MAX(s1.shipping_cost)
        FROM shipments s1
        WHERE s1.origin_hub_id = h.hub_id
          AND s1.shipping_cost < (
              SELECT MAX(s2.shipping_cost)
              FROM shipments s2
              WHERE s2.origin_hub_id = h.hub_id
          )
    ) AS second_highest_cost
FROM hubs h;
