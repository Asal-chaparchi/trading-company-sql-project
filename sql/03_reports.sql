-- =========================
-- Current stock report
-- =========================
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    COALESCE(SUM(
        CASE
            WHEN im.movement_type = 'IN' THEN im.quantity
            WHEN im.movement_type = 'OUT' THEN -im.quantity
            ELSE 0
        END
    ), 0) AS current_stock
FROM products p
LEFT JOIN inventory_movements im
    ON p.product_id = im.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.brand
ORDER BY p.product_id;

-- =========================
-- Sales by product report
-- =========================
SELECT
    p.product_name,
    p.category,
    p.brand,
    SUM(si.quantity) AS total_quantity_sold,
    SUM(si.quantity * si.unit_price) AS total_revenue
FROM sales_items si
JOIN products p
    ON si.product_id = p.product_id
GROUP BY
    p.product_name,
    p.category,
    p.brand
ORDER BY total_revenue DESC;