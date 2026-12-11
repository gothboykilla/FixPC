SELECT p.part_id, p.sku, p.stock_quantity,
       op.order_id, op.quantity, op.unit_price
FROM parts AS p
LEFT JOIN order_parts AS op ON op.part_id = p.part_id AND op.order_id = 999999
WHERE p.part_id = 19;

BEGIN;

UPDATE parts
SET stock_quantity = stock_quantity - 1
WHERE part_id = 19;

SELECT p.part_id, p.sku, p.stock_quantity,
       op.order_id, op.quantity, op.unit_price
FROM parts AS p
LEFT JOIN order_parts AS op ON op.part_id = p.part_id AND op.order_id = 999999
WHERE p.part_id = 19;

INSERT INTO order_parts (order_id, part_id, quantity, unit_price)
VALUES (999999, 19, 1, (SELECT price FROM parts WHERE part_id = 19));

ROLLBACK;

SELECT p.part_id, p.sku, p.stock_quantity,
       op.order_id, op.quantity, op.unit_price
FROM parts AS p
LEFT JOIN order_parts AS op ON op.part_id = p.part_id AND op.order_id = 999999
WHERE p.part_id = 19;
