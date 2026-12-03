/*
Problem: 196. Delete Duplicate Emails
Platform: LeetCode
Difficulty: Easy
Link: https://leetcode.com/problems/delete-duplicate-emails/
Approach: We perform a self-join on the Person table matching records with 
          the exact same email where p1.id > p2.id, and delete the p1 rows. 
          This ensures that for any duplicated email, every occurrence with a 
          larger ID is removed while the record with the smallest ID is preserved.
*/

DELETE p1
FROM 
    Person p1
INNER JOIN 
    Person p2 
    ON p1.email = p2.email 
    AND p1.id > p2.id;