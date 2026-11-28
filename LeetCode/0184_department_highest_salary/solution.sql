/*
Problem: 184. Department Highest Salary
Platform: LeetCode
Difficulty: Medium
Link: https://leetcode.com/problems/department-highest-salary/
Approach: We use a CTE with the RANK() window function partitioned by 
          departmentId and ordered by salary descending. Joining with the 
          Department table and filtering where rnk = 1 cleanly retrieves 
          the top earners per department, naturally handling salary ties.
*/

WITH RankedSalaries AS (
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary,
        RANK() OVER (
            PARTITION BY e.departmentId 
            ORDER BY e.salary DESC
        ) AS rnk
    FROM 
        Employee e
    INNER JOIN 
        Department d 
        ON e.departmentId = d.id
)
SELECT 
    Department, 
    Employee, 
    Salary
FROM 
    RankedSalaries
WHERE 
    rnk = 1;