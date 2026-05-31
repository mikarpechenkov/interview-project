--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE TABLE users(
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    patronymic VARCHAR(50),
    status VARCHAR(10) NOT NULL
);
--rollback DROP TABLE users;