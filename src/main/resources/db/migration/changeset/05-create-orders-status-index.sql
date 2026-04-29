--liquibase formatted sql
--changeset mikarpechenkov:1
CREATE INDEX idx_orders_status ON orders(status);
--rollback DROP INDEX idx_orders_status;