DROP TABLE IF EXISTS order_items PURGE;
DROP TABLE IF EXISTS orders PURGE;
DROP TABLE IF EXISTS promotions PURGE;
DROP SEQUENCE IF EXISTS orders_seq;

CREATE TABLE orders (
                        order_id      NUMBER(12, 0),
                        order_date    DATE,
                        order_mode    VARCHAR2(8 BYTE),
                        customer_id   NUMBER(6, 0),
                        order_status  NUMBER(2, 0),
                        order_total   NUMBER(8, 2) DEFAULT 0,
                        sales_rep_id  NUMBER(6, 0),
                        promotion_id  NUMBER(6, 0),
                        CONSTRAINT pk_orders PRIMARY KEY (order_id),
                        CONSTRAINT ck_orders_mode CHECK (order_mode IN ('direct', 'online'))
);

SELECT column_name, data_type, data_length, data_precision, data_scale, data_default
FROM user_tab_columns
WHERE table_name = 'ORDERS'
ORDER BY column_id;

SELECT constraint_name, constraint_type, search_condition
FROM user_constraints
WHERE table_name = 'ORDERS';

INSERT INTO orders (order_id, order_mode) VALUES (1, 'online');
SELECT order_id, order_mode, order_total FROM orders;

INSERT INTO orders (order_id, order_mode) VALUES (2, 'phone');
ROLLBACK;

-- Q2 ===========================================================================

CREATE TABLE order_items (
                             order_id      NUMBER(12, 0),
                             line_item_id  NUMBER(3, 0),
                             product_id    NUMBER(3, 0),
                             unit_price    NUMBER(8, 2) DEFAULT 0,
                             quantity      NUMBER(8, 0) DEFAULT 0,
                             CONSTRAINT pk_order_items PRIMARY KEY (order_id, line_item_id)
);

SELECT column_name, data_type, data_precision, data_scale, data_default
FROM user_tab_columns
WHERE table_name = 'ORDER_ITEMS'
ORDER BY column_id;

SELECT constraint_name, column_name, position
FROM user_cons_columns
WHERE table_name = 'ORDER_ITEMS';

-- Q3 =================================================================

CREATE TABLE promotions (
                            promo_id    NUMBER(6, 0),
                            promo_name  VARCHAR2(20),
                            CONSTRAINT pk_promotions PRIMARY KEY (promo_id)
);

SELECT column_name, data_type, data_length, data_precision, data_scale
FROM user_tab_columns
WHERE table_name = 'PROMOTIONS'
ORDER BY column_id;

--- Q2.4 =========================================

SELECT LOG(10, 2) AS log10_of_2,
       126 * LOG(10, 2) AS decimal_digits
FROM dual;




--- Q2.5 ========================================
CREATE SEQUENCE orders_seq
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 99999999
    NOCYCLE
    NOCACHE;

SELECT orders_seq.NEXTVAL FROM dual;

SELECT sequence_name, min_value, max_value, increment_by, last_number
FROM user_sequences
WHERE sequence_name = 'ORDERS_SEQ';














