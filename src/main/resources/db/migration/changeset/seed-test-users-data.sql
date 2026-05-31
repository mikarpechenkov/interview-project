--liquibase formatted sql
--changeset mikarpechenkov:1 context:dev
INSERT INTO users(name, surname, patronymic, status)
SELECT (ARRAY['Mikhail', 'Vladimir', 'Andrew', 'Ivan', 'Alex', 'Igor', 'Fedor', 'Egor', 'Max', 'Iliya'])[floor(random()*10+1)],
       (ARRAY['Karepchenkov-test', 'Novozhilov-test', 'Grigorevich-test', 'Lake-test', 'Green-test', 'Yellow-test', 'Brown-test', 'Blue-test'])[floor(random()*8+1)],
       (ARRAY['Fedorovich', 'Valdimirovich', 'Mikhailovich', 'Romanovich', NULL, 'Semenovich', 'Egorovich'])[floor(random()*7+1)],
       'active'
FROM generate_series(1, 100);
--rollback DELETE FROM users WHERE surname LIKE '%-test';