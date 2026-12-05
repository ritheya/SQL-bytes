--Sales Person
--Write a solution to find the names of all the salespersons who did not have any orders related to the company with the name "RED".

select s.name from SalesPerson s
where s.sales_id  not in (
    select o.sales_id from orders o
    join company c
    on c.com_id=o.com_id
    where c.name='RED'
)

--Swap Sex of Employees
--Write a solution to swap all 'f' and 'm' values (i.e., change all 'f' values to 'm' and vice versa) with a single update statement and no intermediate temporary tables.
--Note that you must write a single update statement, do not write any select statement for this problem.

update Salary
set
 sex=case
   when sex='m' then 'f'
   when sex='f' then 'm'
   end