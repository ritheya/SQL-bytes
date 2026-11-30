-- Find Customer Referee
-- Find the names of the customer that are either:
-- referred by any customer with id != 2.
-- not referred by any customer.
select name from Customer
where referee_id !=2 or referee_id is null

--Game Play Analysis I
--Write a solution to find the first login date for each player.
select player_id,min(event_date) as 'first_login' from Activity
group by player_id

-- Big Countries
--A country is big if:
-- it has an area of at least three million (i.e., 3000000 km2), or
-- it has a population of at least twenty-five million (i.e., 25000000).
-- Write a solution to find the name, population, and area of the big countries.
select name,population,area
from World
where area>=3000000 or population>=25000000;
