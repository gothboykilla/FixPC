SELECT count(*) FROM devices;
\copy devices(customer_id,device_type,model,serial_number) FROM 'devices.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
SELECT count(*) FROM devices;

SELECT date_trunc('month', o.accepted_at)::date AS month,
       e.full_name AS administrator,
       count(*) AS accepted_orders
FROM repair_orders AS o
JOIN employees AS e ON e.employee_id = o.admin_id
WHERE o.accepted_at >= TIMESTAMP '2026-11-01 00:00:00'
  AND o.accepted_at < TIMESTAMP '2026-12-01 00:00:00'
GROUP BY date_trunc('month', o.accepted_at), e.employee_id, e.full_name
HAVING count(*) >= 3
ORDER BY month, accepted_orders DESC, e.employee_id;
\copy (SELECT date_trunc('month', o.accepted_at)::date AS month, e.full_name AS administrator, count(*) AS accepted_orders FROM repair_orders AS o JOIN employees AS e ON e.employee_id = o.admin_id WHERE o.accepted_at >= TIMESTAMP '2026-11-01 00:00:00' AND o.accepted_at < TIMESTAMP '2026-12-01 00:00:00' GROUP BY date_trunc('month', o.accepted_at), e.employee_id, e.full_name HAVING count(*) >= 3 ORDER BY month, accepted_orders DESC, e.employee_id) TO 'report.csv' WITH CSV HEADER

INSERT INTO devices(customer_id, device_type, model, serial_number)
SELECT 1, 'laptop', 'Model ' || i, 'DEMO-' || i
FROM generate_series(1, 50000) AS i;
ANALYZE devices;
EXPLAIN ANALYZE SELECT device_id, model FROM devices WHERE model = 'Asus VivoBook';
CREATE INDEX idx_devices_model ON devices(model);
EXPLAIN ANALYZE SELECT device_id, model FROM devices WHERE model = 'Asus VivoBook';
