-- DDL: Table Creation
CREATE TABLE IF NOT EXISTS Weather (
    id INT PRIMARY KEY,
    recordDate DATE UNIQUE,
    temperature INT
);

-- Truncate table to ensure a clean state
TRUNCATE TABLE Weather;

-- DML: Mock Data Insertion (Example 1)
INSERT INTO Weather (id, recordDate, temperature) VALUES
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);