--INSERT dim_date

truncate table dwh.dim_date;
INSERT INTO dwh.dim_date
SELECT
    d   AS full_date,
    toYear(d)    AS year,
    toQuarter(d) AS quarter,
    toMonth(d)   AS month,
    toDayOfMonth(d) AS day
FROM (
    SELECT signup_date as d from stg.users_raw WHERE signup_date IS NOT NULL
    union ALL
    SELECT order_date as d from stg.orders_raw WHERE order_date IS NOT NULL
    union ALL
    SELECT review_date as d from stg.reviews_raw WHERE review_date IS NOT NULL
);

--INSERT dim_users
truncate table dwh.dim_users;
INSERT INTO dwh.dim_users
select Distinct
    user_id,
    name,
    email,
    gender,
    city,
    signup_date
FROM stg.users_raw
WHERE user_id != '';

--INSERT dim_products
truncate table dwh.dim_products;
INSERT INTO dwh.dim_products
SELECT DISTINCT 
	product_id,
	product_name,
	category,
	brand
FROM stg.products_raw
WHERE product_id != '';

--INSERT fact_sales
truncate table dwh.fact_sales;
INSERT INTO dwh.fact_sales
SELECT 
	oit.order_item_id,
	oit.order_id,
	o.user_id,
	oit.product_id,
	o.order_date,
	o.order_status,
	oit.item_price as price,
	oit.quantity,
	o.total_amount
FROM stg.order_items_raw oit
JOIN stg.orders_raw o ON oit.order_id = o.order_id;

--INSERT fact_reviews
truncate table dwh.fact_reviews;
INSERT INTO dwh.fact_reviews
SELECT
	review_id,
	review_date,
	user_id,
	product_id,
	rating,
	review_text
FROM stg.reviews_raw 
WHERE
    review_id != ''
    AND review_date IS NOT NULL
    AND rating BETWEEN 1 AND 5;

--INSERT dwh.fact_events
truncate table dwh.fact_events;
INSERT INTO dwh.fact_events
SELECT 
	event_id,
	user_id,
	product_id,
	event_type,
	event_timestamp
FROM stg.events_raw
WHERE 
    event_id != ''
    AND event_timestamp IS NOT NULL;