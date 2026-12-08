--Project Employees I
--Write an SQL query that reports the average experience years of all the employees for each project, rounded to 2 digits.

select p.project_id,round(avg(e.experience_years),2) as 'average_years'
from Project p
left join Employee e
on p.employee_id=e.employee_id
group by p.project_id

--Product Sales Analysis III
--Write a solution to find all sales that occurred in the first year each product was sold.
--For each product_id, identify the earliest year it appears in the Sales table.
-- Return all sales entries for that product in that year.
-- Return a table with the following columns: product_id, first_year, quantity, and price.

select product_id,year as 'first_year',quantity,price
from Sales
where (product_id,year) in (select product_id,min(year) from sales group by product_id)
