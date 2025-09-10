USE INFORMATION_SCHEMA;
SHOW TABLES
WHERE Tables_in_information_schema
REGEXP '^(event|trigger|routine)';