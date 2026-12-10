--Article Views I
--Write a solution to find all the authors that viewed at least one of their own articles.
--Return the result table sorted by id in ascending order
select distinct author_id as id from Views
where author_id=viewer_id
order by author_id 

--Average Time of Process per Machine
--There is a factory website that has several machines, each running one or more processes. Write a solution to find the average time each machine takes to complete a process.
--The time to complete a process is the 'end' timestamp minus the 'start' timestamp. The average time is calculated by the total time to complete every process on the machine divided by the number of processes that were run on that machine.
--The resulting table should have the machine_id along with the average time as processing_time, which should be rounded to 3 decimal places.
 select s.machine_id,round(avg(e.timestamp-s.timestamp),3) as processing_time 
 from Activity s
 join Activity e
 on s.machine_id=e.machine_id and s.process_id=e.process_id
 where s.activity_type='start'and e.activity_type='end'
 group by s.machine_id
 