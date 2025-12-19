CREATE TABLE hub_customer (
    customer_hk BIGINT PRIMARY KEY,
    segment TEXT NOT NULL,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (customer_hk);

CREATE TABLE hub_product (
    product_hk BIGINT PRIMARY KEY,
    product_key TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (product_hk);

CREATE TABLE hub_geo (
    geo_hk BIGINT PRIMARY KEY,
    postal_code TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (geo_hk);

CREATE TABLE hub_ship_mode (
    ship_mode_hk BIGINT PRIMARY KEY,
    ship_mode TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (ship_mode_hk);

CREATE TABLE hub_order (
    order_hk BIGINT PRIMARY KEY,
    order_id TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (order_hk);

CREATE TABLE hub_invoice (
    invoice_hk BIGINT PRIMARY KEY,
    invoice_id TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (invoice_hk);

CREATE TABLE link_order_customer (
    link_hk BIGINT PRIMARY KEY,
    order_hk BIGINT,
    customer_hk BIGINT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (link_hk);

CREATE TABLE link_order_product (
    link_hk BIGINT PRIMARY KEY,
    order_hk BIGINT,
    product_hk BIGINT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (link_hk);

CREATE TABLE link_order_geo (
    link_hk BIGINT PRIMARY KEY,
    order_hk BIGINT,
    geo_hk BIGINT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (link_hk);

CREATE TABLE link_order_ship (
    link_hk BIGINT PRIMARY KEY,
    order_hk BIGINT,
    ship_mode_hk BIGINT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (link_hk);

CREATE TABLE link_order_invoice (
    link_hk BIGINT PRIMARY KEY,
    order_hk BIGINT,
    invoice_hk BIGINT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (link_hk);

CREATE TABLE sat_customer (
    customer_hk BIGINT,
    segment_desc TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (customer_hk);

CREATE TABLE sat_product (
    product_hk BIGINT,
    category TEXT,
    sub_category TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (product_hk);

CREATE TABLE sat_order_fact (
    order_hk BIGINT,
    sales NUMERIC(12,2),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(12,2),
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (order_hk);

CREATE TABLE sat_invoice (
    invoice_hk BIGINT,
    total_amount NUMERIC(12,2),
    payment_status TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (invoice_hk);

CREATE TABLE sat_geo (
    geo_hk BIGINT,
    country TEXT,
    region TEXT,
    state TEXT,
    city TEXT,
    load_dts TIMESTAMP,
    record_source TEXT
)
DISTRIBUTED BY (geo_hk);