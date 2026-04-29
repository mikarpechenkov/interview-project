--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE TABLE products(
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price NUMERIC(19, 2) NOT NULL
);

-- rollback DROP TABLE products;