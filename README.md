# Data Vault 2.0 - SampleSuperstore

## Обзор модели

### Хабы (Hubs) - 6 таблиц
| Таблица | Ключ | Описание | Распределение |
|---------|------|----------|---------------|
| `hub_customer` | `customer_hk` | Клиенты | `DISTRIBUTED BY (customer_hk)` |
| `hub_product` | `product_hk` | Продукты | `DISTRIBUTED BY (product_hk)` |
| `hub_geo` | `geo_hk` | Геолокации | `DISTRIBUTED BY (geo_hk)` |
| `hub_ship_mode` | `ship_mode_hk` | Способы доставки | `DISTRIBUTED BY (ship_mode_hk)` |
| `hub_order` | `order_hk` | Заказы | `DISTRIBUTED BY (order_hk)` |
| `hub_invoice` | `invoice_hk` | Инвойсы | `DISTRIBUTED BY (invoice_hk)` |

### Линки (Links) - 5 таблиц  
| Таблица | Связь | Ключ | Распределение |
|---------|-------|------|---------------|
| `link_order_customer` | order → customer | `link_hk` | `DISTRIBUTED BY (link_hk)` |
| `link_order_product` | order → product | `link_hk` | `DISTRIBUTED BY (link_hk)` |
| `link_order_geo` | order → geo | `link_hk` | `DISTRIBUTED BY (link_hk)` |
| `link_order_ship` | order → ship_mode | `link_hk` | `DISTRIBUTED BY (link_hk)` |
| `link_order_invoice` | order → invoice | `link_hk` | `DISTRIBUTED BY (link_hk)` |

### Сателлиты (Satellites) - 5 таблиц
| Таблица | Родитель | Атрибуты | Распределение |
|---------|----------|----------|---------------|
| `sat_customer` | `hub_customer` | `segment_desc` | `DISTRIBUTED BY (customer_hk)` |
| `sat_product` | `hub_product` | `category, sub_category` | `DISTRIBUTED BY (product_hk)` |
| `sat_order_fact` | `hub_order` | `sales, quantity, discount, profit` | `DISTRIBUTED BY (order_hk)` |
| `sat_invoice` | `hub_invoice` | `total_amount, payment_status` | `DISTRIBUTED BY (invoice_hk)` |
| `sat_geo` | `hub_geo` | `country, region, state, city` | `DISTRIBUTED BY (geo_hk)` |