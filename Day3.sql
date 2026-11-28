--619. Biggest Single Number
--A single number is a number that appeared only once in the MyNumbers table.
--Find the largest single number. If there is no single number, report null.

sql
# Write your MySQL query statement below
SELECT MAX(num) as num
FROM (
SELECT num
FROM MyNumbers
GROUP BY num
HAVING COUNT(num) = 1
) AS single_numbers;
