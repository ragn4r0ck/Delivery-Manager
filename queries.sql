USE delivery_service;

UPDATE deliveries
SET status = 'delivered', delivery_date = '2026-12-16'
WHERE id = 30;

DELETE FROM deliveries
WHERE id = 32;

SELECT * FROM deliveries;

SELECT *
FROM deliveries
WHERE status = 'pending'
ORDER BY delivery_date;

SELECT *
FROM deliveries
WHERE status = 'delivered'
ORDER BY delivery_date DESC;

SELECT *
FROM deliveries
WHERE amount > 500
ORDER BY amount DESC;

SELECT *
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-10-01' AND '2026-11-30'
ORDER BY delivery_date;

SELECT d.*
FROM deliveries d
INNER JOIN couriers c ON c.id = d.courier_id
WHERE c.name = 'Youssef El Amrani'
ORDER BY d.delivery_date DESC;

SELECT *
FROM deliveries
WHERE description LIKE '%informatique%'
ORDER BY delivery_date DESC;

SELECT *
FROM deliveries
ORDER BY delivery_date DESC;

SELECT *
FROM deliveries
ORDER BY amount DESC;

SELECT *
FROM deliveries
ORDER BY amount DESC
LIMIT 5;

SELECT *
FROM deliveries
ORDER BY id DESC
LIMIT 10;
