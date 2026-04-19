-- approach:
-- apply the recursive CTE to generate all possible combinations of task_id and subtasks_count,
-- then remove duplicate combinations and then filter out the executed ones using join.
WITH RECURSIVE SER AS (
    -- 1. Base Case (Initial Row)
    SELECT 
        task_id, 
        subtasks_count,
        1 AS level  -- We define 'level' here so we can control the depth of recursion
    FROM devops.Tasks
    
    UNION ALL
    
    -- 2. Recursive Step
    SELECT 
        b.task_id,
        -- Dynamic logic: decrease count each iteration, but stay at 1 or higher
        GREATEST(a.subtasks_count - 1, 1),
        a.level + 1
    FROM SER a
    JOIN devops.Tasks b ON a.task_id = b.task_id
    WHERE a.level < (select max(subtasks_count) from devops.Tasks) -- depth will always be controlled max of subtask_count
), cte2 as (
-- remove the duplicate like 
-- task_id,subtask_count = (1,1), (1,1) 
SELECT
task_id,
subtasks_count,
row_number() over(partition by task_id, subtasks_count order by task_id) ranl
FROM SER)
select 
task_id,
subtasks_count
from cte2
where ranl = 1

-- now to complete the question just do the joins with Executed table on key
-- a.task_id = b.task_id and a.subtasks_count != b.subtasks_countuber_request_logs
-- and select the task_id and subtask