-- Сколько заявок приняли администраторы в ноябре, если отобрать сотрудников с тремя заявками и более?
-- Андрей Иванов, Екатерина Лукина и Наталья Миронова приняли по 7 заявок.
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

-- Какие заявки на 25 ноября 2026 года просрочены сильнее среднего?
-- Заявки № 17 и № 18 просрочены на 4 и 3 дня. Этот отчёт выбран для ДЗ 7.
WITH settings AS (
    SELECT DATE '2026-11-25' AS control_date
), overdue AS (
    SELECT o.order_id,
           c.full_name AS customer,
           d.model,
           coalesce(e.full_name, 'Не назначен') AS technician,
           o.due_date,
           settings.control_date - o.due_date AS overdue_days
    FROM repair_orders AS o
    JOIN devices AS d ON d.device_id = o.device_id
    JOIN customers AS c ON c.customer_id = d.customer_id
    LEFT JOIN employees AS e ON e.employee_id = o.technician_id
    CROSS JOIN settings
    WHERE o.accepted_at::date <= settings.control_date
      AND o.due_date < settings.control_date
      AND (o.completed_at IS NULL OR o.completed_at::date > settings.control_date)
      AND (o.cancelled_at IS NULL OR o.cancelled_at::date > settings.control_date)
)
SELECT order_id, customer, model, technician, due_date, overdue_days
FROM overdue
WHERE overdue_days > (SELECT avg(overdue_days) FROM overdue)
ORDER BY overdue_days DESC, order_id;

-- В каком порядке принимали устройства и завершали ремонты?
-- В ленте 41 событие: 24 приёма и 17 завершений.
SELECT accepted_at AS event_time, 'Приём' AS event_type, order_id
FROM repair_orders
UNION ALL
SELECT completed_at, 'Ремонт завершён', order_id
FROM repair_orders
WHERE completed_at IS NOT NULL
ORDER BY event_time, order_id, event_type;
