--liquibase formatted sql
--changeset mikarpechenkov:1 context:dev
INSERT INTO products(name, price)
    SELECT 'test-product-' || generated, ROUND(random()::numeric*(100000-10)+10, 2)
        FROM generate_series(1, 1000) AS generated;
--rollback DELETE FROM products WHERE name LIKE 'test-product-%';
