--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE TABLE order_items(
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    amount INT NOT NULL CHECK (amount > 0),

    PRIMARY KEY (order_id, product_id),

    CONSTRAINT fk_order_items_orders
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,

    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE NO ACTION
);
--rollback DROP TABLE order_items;