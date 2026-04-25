-- Approach
-- 1:Make friendship bidirectional — the Friendship table likely stores each pair only once (e.g., (A, B) but not (B, A)).
-- 2:Use UNION to add the reversed pairs so every user appears as user1_id with their friends as user2_id
-- 3:Join friends' liked pages — join the CTE with the Likes table on user2_id, so for each user we now have a list of all pages their friends have liked
-- 4:Exclude pages the user already likes — use NOT EXISTS to filter out any page that user1_id has already liked themselves. We only want to recommend pages they haven't seen yet
-- 5:Count friend endorsements — group by (user1_id, page_id) and count how many friends liked that page. This gives a "friends who like this page" score per recommendation

solution:
WITH CTE AS (
        SELECT * FROM Friendship
        UNION
        SELECT user2_id, user1_id FROM Friendship
    )
SELECT s.user1_id AS user_id, l.page_id, COUNT(1) AS friends_likes
FROM
    CTE AS s
    LEFT JOIN Likes AS l ON s.user2_id = l.user_id
WHERE
    NOT EXISTS (
        SELECT 1
        FROM Likes AS l2
        WHERE s.user1_id = l2.user_id AND l.page_id = l2.page_id
    )
GROUP BY s.user1_id, page_id;