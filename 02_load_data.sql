create table tmp_data (
    ship_mode text,
    segment text,
    country text,
    city text,
    state text,
    postal_code text,
    region text,
    category text,
    sub_category text,
    sales numeric(10,2),
    quantity int,
    discount numeric(5,2),
    profit numeric(10,2)
);

\copy tmp_data from 'SampleSuperstore.csv' CSV HEADER;

create table tmp_data_updated as
select
    ship_mode,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    category,
    sub_category,
    sales,
    quantity,
    discount,
    profit,
    row_number() over() as row_num,
    md5(row_number() over()::text) as order_id,
    md5(concat_ws('|', segment, country, city, state, postal_code, region)) as customer_id,
    now() as load_date,
    'superstore_csv' as record_source
from tmp_data;

INSERT INTO hub_customer (customer_hk, segment, load_dts, record_source)
SELECT DISTINCT
    hashtext(customer_id) AS customer_hk,
    segment,
    load_date,
    record_source
FROM tmp_data_updated
WHERE customer_id IS NOT NULL;

INSERT INTO hub_product (product_hk, product_key, load_dts, record_source)
SELECT DISTINCT
    hashtext(category || sub_category) AS product_hk,
    category || sub_category AS product_key,
    load_date,
    record_source
FROM tmp_data_updated
WHERE category IS NOT NULL AND sub_category IS NOT NULL;

INSERT INTO hub_geo (geo_hk, postal_code, load_dts, record_source)
SELECT DISTINCT
    hashtext(postal_code) AS geo_hk,
    postal_code,
    load_date,
    record_source
FROM tmp_data_updated
WHERE postal_code IS NOT NULL;

INSERT INTO hub_ship_mode (ship_mode_hk, ship_mode, load_dts, record_source)
SELECT DISTINCT
    hashtext(ship_mode) AS ship_mode_hk,
    ship_mode,
    load_date,
    record_source
FROM tmp_data_updated
WHERE ship_mode IS NOT NULL;

INSERT INTO hub_order (order_hk, order_id, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id) AS order_hk,
    order_id,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL;

INSERT INTO hub_invoice (invoice_hk, invoice_id, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id) AS invoice_hk,
    order_id,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL;

INSERT INTO link_order_customer (link_hk, order_hk, customer_hk, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id || customer_id) AS link_hk,
    hashtext(order_id) AS order_hk,
    hashtext(customer_id) AS customer_hk,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL AND customer_id IS NOT NULL;

INSERT INTO link_order_product (link_hk, order_hk, product_hk, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id || category || sub_category) AS link_hk,
    hashtext(order_id) AS order_hk,
    hashtext(category || sub_category) AS product_hk,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL AND category IS NOT NULL AND sub_category IS NOT NULL;

INSERT INTO link_order_geo (link_hk, order_hk, geo_hk, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id || postal_code) AS link_hk,
    hashtext(order_id) AS order_hk,
    hashtext(postal_code) AS geo_hk,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL AND postal_code IS NOT NULL;

INSERT INTO link_order_ship (link_hk, order_hk, ship_mode_hk, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id || ship_mode) AS link_hk,
    hashtext(order_id) AS order_hk,
    hashtext(ship_mode) AS ship_mode_hk,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL AND ship_mode IS NOT NULL;

INSERT INTO link_order_invoice (link_hk, order_hk, invoice_hk, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id || order_id) AS link_hk,
    hashtext(order_id) AS order_hk,
    hashtext(order_id) AS invoice_hk,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL;

INSERT INTO sat_customer (customer_hk, segment_desc, load_dts, record_source)
SELECT DISTINCT
    hashtext(customer_id) AS customer_hk,
    segment,
    load_date,
    record_source
FROM tmp_data_updated
WHERE customer_id IS NOT NULL;

INSERT INTO sat_product (product_hk, category, sub_category, load_dts, record_source)
SELECT DISTINCT
    hashtext(category || sub_category) AS product_hk,
    category,
    sub_category,
    load_date,
    record_source
FROM tmp_data_updated
WHERE category IS NOT NULL AND sub_category IS NOT NULL;

INSERT INTO sat_order_fact (order_hk, sales, quantity, discount, profit, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id) AS order_hk,
    sales,
    quantity,
    discount,
    profit,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL;

INSERT INTO sat_invoice (invoice_hk, total_amount, payment_status, load_dts, record_source)
SELECT DISTINCT
    hashtext(order_id) AS invoice_hk,
    SUM(sales) AS total_amount,
    'Paid' AS payment_status,
    load_date,
    record_source
FROM tmp_data_updated
WHERE order_id IS NOT NULL
GROUP BY order_id, load_date, record_source;

INSERT INTO sat_geo (geo_hk, country, region, state, city, load_dts, record_source)
SELECT DISTINCT
    hashtext(postal_code) AS geo_hk,
    country,
    region,
    state,
    city,
    load_date,
    record_source
FROM tmp_data_updated
WHERE postal_code IS NOT NULL;