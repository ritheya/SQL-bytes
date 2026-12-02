--  Not Boring Movies
-- Write a solution to report the movies with an odd-numbered ID and a description that is not "boring".
select id,movie,description,rating from Cinema
where id%2=1 and description !='boring'
order by rating desc

-- Triangle Judgement
-- Report for every three line segments whether they can form a triangle.
select x,y,z,
 case
  when x+y>z and y+z>x and z+x>y
  then 'Yes'
  else 'No'
 end as 'Triangle'
from Triangle

-- Invalid Tweets
--Write a solution to find the IDs of the invalid tweets. The tweet is invalid if the number of characters used in the content of the tweet is strictly greater than 15.
select tweet_id from Tweets
where length(content) >15

--Recyclable and Low Fat Products
--Write a solution to find the ids of products that are both low fat and recyclable.
--Return the result table in any order.

select product_id from Products
where low_fats='Y' and recyclable='Y'

