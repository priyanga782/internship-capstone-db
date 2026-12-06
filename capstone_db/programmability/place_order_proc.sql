CREATE OR REPLACE PROCEDURE place_order(
    p_customer_id INT,
    p_product_id INT,
    p_quantity INT,
    p_delivery_note TEXT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_quantity <= 0 THEN
        RAISE EXCEPTION 'Quantity must be greater than 0';
    END IF;

    INSERT INTO orders (
        customer_id,
        product_id,
        order_date,
        quantity,
        order_status,
        delivery_note
    )
    VALUES (
        p_customer_id,
        p_product_id,
        CURRENT_DATE,
        p_quantity,
        'Pending',
        p_delivery_note
    );
END;
$$;