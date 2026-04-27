create database if not exists stg;

---STAGING слой хранит данные из csv без ограничений и связей
--Users

DROP TABLE IF EXISTS stg.users_raw;
CREATE TABLE stg.users_raw (
    user_id       String,
    name     	  Nullable(String),
    email         Nullable(String),
    gender        Nullable(String),
    city          Nullable(String),
    signup_date   Nullable(Date)
)
ENGINE=MergeTree
Order by user_id;

--Products

DROP TABLE IF EXISTS stg.products_raw;
CREATE TABLE stg.products_raw (
    product_id      String,
    product_name    Nullable(String),
    category        Nullable(String),
    brand           Nullable(String),
    price           Nullable(Decimal(8,2)),
    rating          Nullable(UInt8)
)
ENGINE=MergeTree
Order by product_id;


--Orders

DROP TABLE IF EXISTS stg.orders_raw;
CREATE TABLE stg.orders_raw (
    order_id     String,
    user_id      String,
    order_date   Nullable(Date),
    order_status Nullable(String),
    total_amount Nullable(Decimal(12,2))
)
ENGINE=MergeTree
Order by (user_id, order_id);

--Order Items

DROP TABLE IF EXISTS stg.order_items_raw;
CREATE TABLE stg.order_items_raw (
    order_item_id   String,
    order_id        String,
    product_id      String,
    user_id			String, --rm
    quantity        Nullable(UInt16),
    item_price      Nullable(Decimal(8,2)),
    item_total      Nullable(Decimal(8,2))
)
ENGINE=MergeTree
Order by (order_id, order_item_id, product_id, user_id);

--Reviews

DROP TABLE IF EXISTS stg.reviews_raw;
CREATE TABLE stg.reviews_raw (
    review_id    String,
    order_id	 String,
    user_id      String,
    product_id   String,
    rating       Nullable(UInt8),
    review_text  Nullable(String),
    review_date  Nullable(Date)
)
ENGINE=MergeTree
Order by (user_id, order_id, product_id, review_id);

DROP TABLE IF EXISTS stg.events_raw;
CREATE TABLE stg.events_raw (
    event_id    String,
    user_id     String,
    product_id  String,
    event_type  Nullable(String),
    event_timestamp Nullable(DateTime)
)
ENGINE=MergeTree
Order by (user_id, event_id, product_id);