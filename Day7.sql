-- Nth Highest Salary
--Write a solution to find the nth highest distinct salary from the Employee table. If there are less than n distinct salaries, return null.
CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
set N=N-1;
  RETURN (
     select distinct salary  from Employee
     order by salary desc
     limit N,1
  );
END

--Rank Scores
--Write a solution to find the rank of the scores. The ranking should be calculated according to the following rules:
-- The scores should be ranked from the highest to the lowest.
-- If there is a tie between two scores, both should have the same ranking.
-- After a tie, the next ranking number should be the next consecutive integer value. In other words, there should be no holes between ranks.
-- Return the result table ordered by score in descending order.

select score, 
dense_rank() over(order by score desc)
 as 'rank' from Scores

--Consecutive Numbers
--Find all numbers that appear at least three times consecutively.
select distinct num as  ConsecutiveNums from
(select num,
lag(num) over(order by id) as prev,
lead(num)over(order by id) as next
from Logs) as t
where num=prev and num=next