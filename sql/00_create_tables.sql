create table if not exists customers(
    customer_id varchar(64) primary key,
    customer_unique_id varchar(64),
    customer_zip_code_prefix integer,
    customer_city varchar(64),
    customer_state varchar(64)
);

create table if not exists geolocations(
    geolocation_zip_code_prefix integer,
    geolocation_lat decimal(9, 6),
    geolocation_lng decimal(9, 6),
    geolocation_city varchar(64),
    geolocation_state varchar(64)
);

create table if not exists orders(
    order_id varchar(64) primary key,
    customer_id varchar(64) references customers(customer_id),
    order_status varchar(32),
    order_purchase_timestamp timestamp,
    order_approved_at timestamp,
    order_delivered_carrier_date timestamp,
    order_delivered_customer_date timestamp,
    order_estimated_delivery_date date
);

create table if not exists product_category_name_translation(
    product_category_name varchar(64),
    product_category_name_english varchar(64)
);

create table if not exists products(
    product_id varchar(64) primary key,
    product_category_name varchar(64),
    product_name_lenght float,
    product_description_lenght float,
    product_photos_qty float,
    product_weight_g float,
    product_length_cm float,
    product_height_cm float,
    product_width_cm float
);

create table if not exists sellers(
    seller_id varchar(64) primary key,
    seller_zip_code_prefix integer,
    seller_city varchar(64),
    seller_state varchar(64)
);

create table if not exists order_items(
    order_id varchar(64),
    order_item_id smallint,
    product_id varchar(64) references products(product_id),
    seller_id varchar(64) references sellers(seller_id),
    shipping_limit_date timestamp,
    price decimal(16, 2),
    freight_value decimal(16, 2),
    CONSTRAINT order_order_item PRIMARY KEY (order_id, order_item_id)
);

create table if not exists order_payments(
    order_id varchar(64),
    payment_sequential int2,
    payment_type varchar(64),
    payment_installments integer,
    payment_value decimal(16, 2),
    CONSTRAINT order_payment PRIMARY KEY (order_id, payment_sequential)
);

create table if not exists order_reviews(
    review_id varchar(64),
    order_id varchar(64),
    review_score int2,
    review_comment_title varchar(64),
    review_comment_message text,
    review_creation_date date,
    review_answer_timestamp timestamp,
    CONSTRAINT order_review PRIMARY KEY (order_id, review_id)
);