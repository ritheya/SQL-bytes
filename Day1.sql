-- combine two table
-- Write a solution to report the first name, last name, city, and state of each person in the Person table. If the address of a personId is not present in the Address table, report null instead.
-- Return the result table in any order.
-- The result format is in the following example.
SELECT name,bonus 
FROM Employee 
Left join Bonus
on Employee.empId=Bonus.empId
where bonus<1000 and empId not in Bonus


--Employee Bonus
-- Write a solution to report the name and bonus amount of each employee who satisfies either of the following:
-- The employee has a bonus less than 1000.
-- The employee did not get any bonus.
-- Return the result table in any order.
-- The result format is in the following example.
select A.name, B.bonus 
from Employee as A
Left Join Bonus as B
on A.empID = B.empID
where 
B.bonus < 1000 or B.bonus is null 

-- employee earning more than manager
-- Write a solution to find the employees who earn more than their managers.
-- Return the result table in any order.
-- The result format is in the following example.
Select a.name as 'Employee' From Employee a
join employee b
on a.managerId=b.id
where a.salary>b.salary

-- duplicate email
-- Write a solution to report all the duplicate emails. Note that it's guaranteed that the email field is not NULL.
-- Return the result table in any order.
-- The result format is in the following example.
select email as "Email" from Person
group by email
having count(email)>1

--no order customers
-- Write a solution to find all customers who never order anything.
-- Return the result table in any order.
-- The result format is in the following example.
select name as 'Customers'From Customers c
left join Orders o
on c.id = o.customerId
where o.id is null