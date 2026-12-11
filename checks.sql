SELECT 'customers' AS table_name, COUNT(*) FROM customers
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'devices', COUNT(*) FROM devices
UNION ALL SELECT 'repair_orders', COUNT(*) FROM repair_orders
UNION ALL SELECT 'services', COUNT(*) FROM services
UNION ALL SELECT 'order_services', COUNT(*) FROM order_services
UNION ALL SELECT 'parts', COUNT(*) FROM parts
UNION ALL SELECT 'order_parts', COUNT(*) FROM order_parts;

INSERT INTO devices (customer_id, device_type, model)
VALUES (99999, 'laptop', 'Test');

INSERT INTO customers (full_name, phone)
VALUES ('Тест', '+79000000001');
