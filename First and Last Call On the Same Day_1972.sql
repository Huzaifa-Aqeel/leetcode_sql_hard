-- NOTE: i added the 1 extra row in table to make sure we have a case where a user calls 2 different people in the same day, 
-- so we can test our query with that case as well

-- APPROACH:

-- Make calls bidirectional — the Calls table stores each call with a caller_id and recipient_id,
-- because of condition in question: 'Calls are counted regardless of being the caller or the recipient'
-- To do so, Use UNION to add reversed rows so every participant appears as caller_id in their calls
-- Group by user and day — group by caller_id and date(call_time) so we're looking at each user's activity per day independently
-- and count the distinct recipient_id he talked on that day 
-- Filter with HAVING count(distinct recipient_id) = 1 
-- hence only keep groups where the user talked to exactly one unique person the entire day,
-- meaning: its first and last calls on any day were with the same person 

-- SQL Query:

with cte as (SELECT * FROM devops.Calls
union
select recipient_id,caller_id,call_time
from devops.Calls)
select 
caller_id
from cte
group by caller_id , date(call_time)
having count(distinct recipient_id) = 1