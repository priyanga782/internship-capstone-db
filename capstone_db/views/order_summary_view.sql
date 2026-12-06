CREATE OR REPLACE VIEW order_summary_view AS
SELECT
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    order_status,
    delivery_note
FROM orders;