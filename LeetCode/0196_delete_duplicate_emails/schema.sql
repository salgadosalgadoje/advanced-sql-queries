-- DDL: Table Creation
CREATE TABLE IF NOT EXISTS Person (
    id INT PRIMARY KEY,
    email VARCHAR(255)
);

-- Truncate table to ensure a clean state
TRUNCATE TABLE Person;

-- DML: Mock Data Insertion (Example 1)
INSERT INTO Person (id, email) VALUES
(1, 'john@example.com'),
(2, 'bob@example.com'),
(3, 'john@example.com');