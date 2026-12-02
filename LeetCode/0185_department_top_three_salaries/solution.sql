/*
Problem: 185. Department Top Three Salaries
Platform: LeetCode
Difficulty: Hard
Link: https://leetcode.com/problems/department-top-three-salaries/
Approach: We use a CTE with the DENSE_RANK() window function partitioned by 
          departmentId and ordered by salary descending. Unlike RANK(), 
          DENSE_RANK() assigns consecutive ranks without gaps when salary ties 
          occur, ensuring that the top three *unique* salaries per department 
          are accurately captured when filtering with rnk <= 3.
*/

WITH RankedSalaries AS (
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary,
        DENSE_RANK() OVER (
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
    rnk <= 3;