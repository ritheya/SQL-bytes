-- Customer Placing the Largest Number of Orders
-- Write a solution to find the customer_number for the customer who has placed the largest number of orders.
-- The test cases are generated so that exactly one customer will have placed more orders than any other customer.
-- The result format is in the following example.
select customer_number from Orders
group by customer_number 
order by count(*) desc
limit 1


-- Classes With at Least 5 Students
-- Write a solution to find all the classes that have at least five students.
select  class from Courses
group by class 
having count(student)>=5

-- Product Sales Analysis I
-- Write a solution to report the product_name, year, and price for each sale_id in the Sales table.
select p.product_name,s.year,s.price
from Product p
inner join Sales s
on  p.product_id=s.product_id

