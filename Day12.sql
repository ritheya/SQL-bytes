--Reformat Department Table
--Reformat the table such that there is a department id column and a revenue column for each month.

select id,
Max(case when month='jan' then revenue end)as Jan_Revenue,
Max(case when month='feb' then revenue end)as Feb_Revenue,
Max(case when month='mar' then revenue end)as Mar_Revenue,
Max(case when month='apr' then revenue end)as Apr_Revenue,
Max(case when month='may' then revenue end)as May_Revenue,
Max(case when month='jun' then revenue end)as Jun_Revenue,
Max(case when month='jul' then revenue end)as Jul_Revenue,
Max(case when month='aug' then revenue end)as Aug_Revenue,
Max(case when month='sep' then revenue end)as Sep_Revenue,
Max(case when month='oct' then revenue end)as Oct_Revenue,
Max(case when month='nov' then revenue end)as Nov_Revenue,
Max(case when month='dec' then revenue end)as Dec_Revenue
from Department
group by id
--Rearrange Products Table
--Write a solution to rearrange the Products table so that each row has (product_id, store, price). If a product is not available in a store, do not include a row with that product_id and store combination in the result table.

# Write your MySQL query statement below
select product_id,'store1' as store ,store1 as price from products
where store1 is not null
union all
select product_id,'store2' as store ,store2 as price from products
where store2 is not null
union all
select product_id,'store3' as store ,store3 as price from products
where store3 is not null