create database if not exists dwh;
---Dimension
--USERS

DROP TABLE IF EXISTS dwh.dim_users;
CREATE TABLE dwh.dim_users(
    user_id      String,
    user_name    String,
    email        String,
    gender       String,
    city         String,
    signup_date  Date
)
ENGINE = MergeTree
ORDER BY user_id;

--PRODUCTS

DROP TABLE IF EXISTS dwh.dim_products;
CREATE TABLE dwh.dim_products(
    product_id    String,
    product_name  String,
    category      String,
    brand         String
)
ENGINE = MergeTree
ORDER BY product_id;

--DATE

DROP TABLE IF EXISTS dwh.dim_date;
CREATE TABLE dwh.dim_date(
    date        Date,
    year        UInt16,
    quarter     UInt8,
    month       UInt8,
    day         UInt8
)
ENGINE = MergeTree
ORDER BY date;

---Facts
--SALES

DROP TABLE IF EXISTS dwh.fact_sales;
CREATE TABLE dwh.fact_sales(
    order_item_id String,
    order_id      String,
    user_id       String,
    product_id    String,
    order_date    Date,
    order_status  String,
    price         Decimal(8,2),
    quantity      UInt16,
    total_amount  Decimal(12,2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(order_date)
ORDER BY (user_id, order_date, order_id);

--EVENTS

DROP TABLE IF EXISTS dwh.fact_events;
CREATE TABLE dwh.fact_events(
    event_id        String,
    user_id         String,
    product_id      Nullable(String),
    event_type      String,
    event_timestamp DateTime
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(event_timestamp)
ORDER BY (user_id, event_timestamp);

--REVIEWS

DROP TABLE IF EXISTS dwh.fact_reviews;
CREATE TABLE dwh.fact_reviews(
    review_id    String,
    review_date  Date,
    user_id      String,
    product_id   String,
    rating       UInt8,
    review_text  String
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(review_date)
ORDER BY (product_id, review_date);