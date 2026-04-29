--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE TABLE orders(
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) NOT NULL
);

--rollback DROP TABLE orders;