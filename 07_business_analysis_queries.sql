USE swiggy_sales_dw;

-- 1. Monthly revenue trend
SELECT
    dd.year_number,
    dd.month_number,
    dd.month_name,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue,
    ROUND(AVG(fo.total_amount), 2) AS average_order_value
FROM fact_orders fo
JOIN dim_date dd
    ON dd.date_key = fo.date_key
GROUP BY dd.year_number, dd.month_number, dd.month_name
ORDER BY dd.year_number, dd.month_number;

-- 2. Top cities by order volume
SELECT
    dl.city,
    dl.state,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue
FROM fact_orders fo
JOIN dim_location dl
    ON dl.location_key = fo.location_key
GROUP BY dl.city, dl.state
ORDER BY total_orders DESC, total_revenue DESC;

-- 3. Cuisine/category performance
SELECT
    dc.category_name,
    COUNT(fo.order_id) AS total_orders,
    SUM(fo.quantity) AS total_items_sold,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue,
    ROUND(AVG(fo.total_amount), 2) AS average_order_value
FROM fact_orders fo
JOIN dim_category dc
    ON dc.category_key = fo.category_key
GROUP BY dc.category_name
ORDER BY total_revenue DESC;

-- 4. Revenue contribution by state
SELECT
    dl.state,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue,
    ROUND(
        SUM(fo.total_amount) * 100.0 / SUM(SUM(fo.total_amount)) OVER (),
        2
    ) AS revenue_contribution_percentage
FROM fact_orders fo
JOIN dim_location dl
    ON dl.location_key = fo.location_key
GROUP BY dl.state
ORDER BY total_revenue DESC;

-- 5. Top restaurants by revenue
SELECT
    dr.restaurant_name,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue
FROM fact_orders fo
JOIN dim_restaurant dr
    ON dr.restaurant_key = fo.restaurant_key
GROUP BY dr.restaurant_name
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Most ordered dishes
SELECT
    dish.dish_name,
    dc.category_name,
    SUM(fo.quantity) AS total_quantity_sold,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue
FROM fact_orders fo
JOIN dim_dish dish
    ON dish.dish_key = fo.dish_key
JOIN dim_category dc
    ON dc.category_key = fo.category_key
GROUP BY dish.dish_name, dc.category_name
ORDER BY total_quantity_sold DESC, total_revenue DESC;

-- 7. Payment method analysis
SELECT
    payment_method,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_amount), 2) AS total_revenue
FROM fact_orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- 8. Average order value by city
SELECT
    dl.city,
    dl.state,
    ROUND(AVG(fo.total_amount), 2) AS average_order_value,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue
FROM fact_orders fo
JOIN dim_location dl
    ON dl.location_key = fo.location_key
GROUP BY dl.city, dl.state
ORDER BY average_order_value DESC;

