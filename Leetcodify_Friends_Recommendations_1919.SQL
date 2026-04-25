-- Approach
-- 1: Join Friendship with Listens on user2_id — for every friend pair, pull the songs and days that user2_id has listened to
-- 2: Join the result back to Listens on user1_id — match on both song_id and day, so we only keep rows where user1_id listened to the exact same song on the exact same day as user2_id
-- 3: Group by the friend pair (user1_id, user2_id) and count distinct matching song_ids
-- 4: Filter with HAVING count(distinct song_id) >= 3 — only keep pairs who share at least 3 common (song, day) combinations, meaning they are "similar" friends
-- SOLUTION :

with cte as (SELECT 
a.user1_id,
a.user2_id,
b.song_id,
b.day
FROM devops.Friendship2 a
join devops.Listens b
on a.user2_id = b.user_id)
select 
c.user1_id,
c.user2_id
from cte c
join devops.Listens d
on c.user1_id = d.user_id and c.song_id = d.song_id and c.day = d.day
group by c.user1_id, c.user2_id
having count(distinct c.song_id) >= 3
