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

SELECT SUM(amount) AS total_amount
FROM deliveries;

SELECT SUM(amount) AS total_delivered
FROM deliveries
WHERE status = 'delivered';

SELECT SUM(amount) AS total_pending
FROM deliveries
WHERE status = 'pending';

SELECT COUNT(*) AS total_deliveries
FROM deliveries;

SELECT AVG(amount) AS average_amount
FROM deliveries;

SELECT *
FROM deliveries
ORDER BY amount DESC
LIMIT 1;

SELECT *
FROM deliveries
ORDER BY amount ASC
LIMIT 1;

SELECT SUM(amount) AS total_delivered_november
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date >= '2026-11-01'
  AND delivery_date < '2026-12-01';

SELECT COUNT(*) AS delivered_count_november
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date >= '2026-11-01'
  AND delivery_date < '2026-12-01';

SELECT d.id, d.order_reference, d.description, d.amount, d.status, d.delivery_date, c.name AS courier_name
FROM deliveries d
INNER JOIN couriers c ON c.id = d.courier_id
ORDER BY d.delivery_date DESC, d.id DESC;

SELECT c.id, c.name, COUNT(d.id) AS delivery_count
FROM couriers c
LEFT JOIN deliveries d ON d.courier_id = c.id
GROUP BY c.id, c.name
ORDER BY delivery_count DESC, c.name;

SELECT c.id, c.name
FROM couriers c
LEFT JOIN deliveries d ON d.courier_id = c.id
WHERE d.id IS NULL;

SELECT c.id, c.name, COALESCE(SUM(d.amount), 0) AS total_amount
FROM couriers c
LEFT JOIN deliveries d ON d.courier_id = c.id
GROUP BY c.id, c.name
ORDER BY total_amount DESC;

SELECT c.id, c.name, COUNT(d.id) AS delivered_count
FROM couriers c
LEFT JOIN deliveries d ON d.courier_id = c.id AND d.status = 'delivered'
GROUP BY c.id, c.name
ORDER BY delivered_count DESC, c.name;

SELECT c.id, c.name, SUM(d.amount) AS total_amount
FROM couriers c
INNER JOIN deliveries d ON d.courier_id = c.id
GROUP BY c.id, c.name
HAVING SUM(d.amount) > 5000
ORDER BY total_amount DESC;

SELECT DATE_FORMAT(delivery_date, '%Y-%m') AS month, SUM(amount) AS total_amount
FROM deliveries
GROUP BY DATE_FORMAT(delivery_date, '%Y-%m')
ORDER BY total_amount DESC
LIMIT 1;

SELECT *
FROM deliveries
WHERE amount > (SELECT AVG(amount) FROM deliveries)
ORDER BY amount DESC;

SELECT
    SUM(CASE WHEN delivery_date >= '2026-10-01' AND delivery_date < '2026-11-01' THEN amount ELSE 0 END) AS total_october,
    SUM(CASE WHEN delivery_date >= '2026-11-01' AND delivery_date < '2026-12-01' THEN amount ELSE 0 END) AS total_november
FROM deliveries;
