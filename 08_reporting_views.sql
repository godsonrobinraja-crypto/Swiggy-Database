USE swiggy_sales_dw;

CREATE OR REPLACE VIEW vw_monthly_revenue AS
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
GROUP BY dd.year_number, dd.month_number, dd.month_name;

CREATE OR REPLACE VIEW vw_city_performance AS
SELECT
    dl.city,
    dl.state,
    COUNT(fo.order_id) AS total_orders,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue,
    ROUND(AVG(fo.total_amount), 2) AS average_order_value
FROM fact_orders fo
JOIN dim_location dl
    ON dl.location_key = fo.location_key
GROUP BY dl.city, dl.state;

CREATE OR REPLACE VIEW vw_category_performance AS
SELECT
    dc.category_name,
    COUNT(fo.order_id) AS total_orders,
    SUM(fo.quantity) AS total_items_sold,
    ROUND(SUM(fo.total_amount), 2) AS total_revenue
FROM fact_orders fo
JOIN dim_category dc
    ON dc.category_key = fo.category_key
GROUP BY dc.category_name;

CREATE OR REPLACE VIEW vw_state_revenue_contribution AS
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
GROUP BY dl.state;

