USE swiggy_sales_dw;

INSERT INTO fact_orders (
    order_id,
    date_key,
    location_key,
    restaurant_key,
    category_key,
    dish_key,
    customer_id,
    quantity,
    item_price,
    gross_amount,
    discount_amount,
    delivery_fee,
    total_amount,
    payment_method,
    order_status
)
SELECT
    s.order_id,
    d.date_key,
    l.location_key,
    r.restaurant_key,
    c.category_key,
    dish.dish_key,
    s.customer_id,
    s.quantity,
    s.item_price,
    ROUND(s.quantity * s.item_price, 2) AS gross_amount,
    s.discount_amount,
    s.delivery_fee,
    ROUND((s.quantity * s.item_price) - s.discount_amount + s.delivery_fee, 2) AS total_amount,
    s.payment_method,
    s.order_status
FROM stg_swiggy_orders s
JOIN dim_date d
    ON d.full_date = s.order_date
JOIN dim_location l
    ON l.city = TRIM(s.city)
   AND l.state = TRIM(s.state)
JOIN dim_restaurant r
    ON r.restaurant_id = s.restaurant_id
JOIN dim_category c
    ON c.category_name = TRIM(s.category)
JOIN dim_dish dish
    ON dish.dish_name = TRIM(s.dish_name)
   AND dish.category_key = c.category_key
WHERE s.order_status = 'Delivered'
  AND s.order_id IS NOT NULL
  AND s.order_date IS NOT NULL
  AND s.quantity > 0
  AND s.item_price >= 0
  AND s.discount_amount >= 0
  AND s.delivery_fee >= 0
ON DUPLICATE KEY UPDATE
    date_key = VALUES(date_key),
    location_key = VALUES(location_key),
    restaurant_key = VALUES(restaurant_key),
    category_key = VALUES(category_key),
    dish_key = VALUES(dish_key),
    customer_id = VALUES(customer_id),
    quantity = VALUES(quantity),
    item_price = VALUES(item_price),
    gross_amount = VALUES(gross_amount),
    discount_amount = VALUES(discount_amount),
    delivery_fee = VALUES(delivery_fee),
    total_amount = VALUES(total_amount),
    payment_method = VALUES(payment_method),
    order_status = VALUES(order_status);

