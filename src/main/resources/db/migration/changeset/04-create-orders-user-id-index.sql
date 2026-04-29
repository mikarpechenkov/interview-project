--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE INDEX idx_orders_user_id ON orders(user_id);
--rollback DROP INDEX idx_orders_user_id;