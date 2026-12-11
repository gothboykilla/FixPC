SELECT p.part_id, p.sku, p.stock_quantity,
       op.order_id, op.quantity, op.unit_price
FROM parts AS p
LEFT JOIN order_parts AS op ON op.part_id = p.part_id AND op.order_id = 20
WHERE p.part_id = 5;

BEGIN;

UPDATE parts
SET stock_quantity = stock_quantity - 2
WHERE part_id = 5;

INSERT INTO order_parts (order_id, part_id, quantity, unit_price)
VALUES (20, 5, 2, (SELECT price FROM parts WHERE part_id = 5))
ON CONFLICT (order_id, part_id) DO UPDATE
SET quantity = order_parts.quantity + EXCLUDED.quantity;

COMMIT;

SELECT p.part_id, p.sku, p.stock_quantity,
       op.order_id, op.quantity, op.unit_price
FROM parts AS p
LEFT JOIN order_parts AS op ON op.part_id = p.part_id AND op.order_id = 20
WHERE p.part_id = 5;
