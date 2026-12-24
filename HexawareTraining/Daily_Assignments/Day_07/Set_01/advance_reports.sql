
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
