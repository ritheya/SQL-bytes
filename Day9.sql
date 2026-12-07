-- Exchange Seats
--Write a solution to swap the seat id of every two consecutive students. If the number of students is odd, the id of the last student is not swapped.
--Return the result table ordered by id in ascending order.
select id ,coalesce(if(id%2=1,lead(student)over(order by id),lag(student) over(order by id)),student) as Student from Seat
order by id
--Sales Analysis III
--Write a solution to report the products that were only sold in the first quarter of 2019. That is, between 2019-01-01 and 2019-03-31 inclusive.

select p.product_id ,p.product_name
from Product p
left join Sales s
on p.Product_id=s.product_id
group by p.product_id,p.product_name
having min(sale_date)>='2019-01-01'
and max(sale_date)<='2019-03-31'

