-- second high salary
-- 
select 
(select salary  from Employee
where salary < max(salary)
limit 1 offest 1)
as 'SecondHighestSalary'

--Delete Duplicate Emails
-- Write a solution to delete all duplicate emails, keeping only one unique email with the smallest id.
-- For SQL users, please note that you are supposed to write a DELETE statement and not a SELECT one.
DELETE p1
FROM Person AS p1
JOIN Person AS p2
ON p1.email = p2.email AND p1.id > p2.id;

--Rising Temperature
--Write a solution to find all dates' id with higher temperatures compared to its previous calendar dates (yesterday).

# Write your MySQL query statement below
select id from Weather w1
where temperature>(select temperature from Weather w2
where w2.recorddate= date_sub(w1.recordDate, interval 1 day) 
)