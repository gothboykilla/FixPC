SELECT o.order_id, c.full_name AS customer, d.model, o.problem, o.status, o.accepted_at
FROM repair_orders o
JOIN devices d ON d.device_id = o.device_id
JOIN customers c ON c.customer_id = d.customer_id
ORDER BY o.accepted_at DESC, o.order_id DESC
LIMIT 10;

SELECT d.device_id, d.model, c.full_name AS customer, d.device_type
FROM devices d
JOIN customers c ON c.customer_id = d.customer_id
WHERE d.model ILIKE '%Lenovo%' AND d.device_type = 'laptop'
ORDER BY d.model, d.device_id;

SELECT o.order_id, d.model, o.completed_at,
       CASE
           WHEN o.cancelled_at IS NOT NULL THEN 'Отменена'
           WHEN o.issued_at IS NOT NULL THEN 'Выдана'
           WHEN o.completed_at IS NOT NULL THEN 'Готова'
           WHEN o.status = 'accepted' AND o.completed_at IS NULL THEN 'Принята'
           ELSE 'В ремонте'
       END AS status_name,
       COALESCE(e.full_name, 'Не назначен') AS technician,
       COALESCE(o.issued_at::date, o.cancelled_at::date, o.completed_at::date, DATE '2026-12-02')
           - o.accepted_at::date AS duration_days
FROM repair_orders o
JOIN devices d ON d.device_id = o.device_id
LEFT JOIN employees e ON e.employee_id = o.technician_id
WHERE o.order_id IN (1, 18, 19)
ORDER BY o.order_id;
