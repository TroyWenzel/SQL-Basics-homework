-- Questions
-- ===================== 1 =======================
-- How many users have 'travel' in their bio?
-- Type: Counting, filtering by string pattern.
SELECT bio, COUNT(*) FROM users WHERE bio LIKE '%travel%';
-- ANSWER: 2 users have 'travel' in their bio
-- This query searches through all the bios of the users for the word travel.

-- ===================== 2 =======================
-- How many posts were created between May 1st and May 10th, 2023?
-- Type: Counting, filtering by date range.
SELECT COUNT(*) AS total_posts FROM posts WHERE created_at BETWEEN '2023-05-01' AND '2023-05-10';
-- ANSWER: 1 post has been created between 5/1/2023 and 5/10/2023
-- This query searches through all of the posts and counts how many were created 
--  between the dates of May 1st and May 10th, 2023.

-- ===================== 3 =======================
-- What user has the most comments? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT user_id, COUNT(*) as comment_count 
FROM comments 
GROUP BY user_id
ORDER BY comment_count DESC
LIMIT 1;
-- ANSWER: user 2 posted the most with 6
-- This query groups all comments by the user who made them, then counts how many
--  comments each user has made. The order is descending so the most will be on top

-- ===================== 4 =======================
-- How many users have usernames that end with 'er'?
-- Type: Counting, filtering by string pattern.
SELECT COUNT(*) FROM users WHERE username LIKE '%er';
-- ANSWER: 2 users have usernames that end with 'er'
-- This query uses LIKE to find usernames with a specific criteria. The %er means
--  it is looking for names that can have all sorts of characters in front but end in er

-- ===================== 5 =======================
-- What post has the most comments? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) as comment_count 
FROM comments 
GROUP BY post_id 
ORDER BY comment_count DESC 
LIMIT 1;
-- ANSWER: The 1st post has the most comments
-- This query groups all comments by which post they belong to, then counts the number
--  of comments per post. The order is descending so the one with the most will be on top

-- ===================== 6 =======================
-- How many different user IDs have posted content?
-- Type: Counting distinct values.
SELECT COUNT(DISTINCT user_id) AS unique_posters
FROM posts;
-- ANSWER: 50 users have have posted content
-- This query counts the user IDs who have posted content and the DISTINCT makes sure that each
--  user is counted only once regardless of how many posts they've made

-- ===================== 7 =======================
-- What user has the most people following them? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT followed_id, COUNT(*) as follower_count 
FROM following 
GROUP BY followed_id 
ORDER BY follower_count DESC 
LIMIT 1;
-- ANSWER: User 1 has the most people following them with 7
-- This query looks at the following table and groups by followed_id (the person being followed), then
--  counts how many followers each user has. The order is descending so the one with the most will be on top

-- ===================== 8 =======================
-- From users who joined in February 2023, how many have usernames containing 'john'?
-- Type: Counting, filtering by date and string pattern.
SELECT COUNT(*) FROM users 
WHERE created_at >= '2023-02-01' AND created_at < '2023-03-01' 
AND username LIKE '%john%';
-- ANSWER: 0 users that have joined in Feb 2023 have their usernames contain john
-- This query filters users by two conditions: they must have joined during February 2023 
--  (between Feb 1 and before Mar 1), AND their username must contain 'john' anywhere within it.

-- ===================== 9 =======================
-- From users who joined in March 2023, how many have usernames containing 'mar'?
-- Type: Counting, filtering by date and string pattern.
SELECT COUNT(*) FROM users 
WHERE created_at BETWEEN '2023-03-01' AND '2023-03-31' 
AND username LIKE '%mar%';
-- ANSWER: 0 users that have joined in Mar 2023 have their usernames contain mar
-- This query filters for users who joined specifically in March 2023 and have 'mar' 
--  somewhere in their username.

-- ===================== 10 =======================
-- What post has the most reactions? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) as reaction_count 
FROM reactions 
GROUP BY post_id 
ORDER BY reaction_count DESC 
LIMIT 1;
-- ANSWER: The 1st post has had the most reactions(technically it shows post 1, but they all have 5 reactions)
-- This query groups all reactions by the post they're attached to, then counts the total number
--  of reactions each post received. The order is descending so the one with the most will be on top



-- ===================== BONUS FROM 10a =======================
-- Attempt to try to use JOINs for one of the questions
SELECT 
    reactions.post_id, -- Get post_id from the REACTIONS table
    COUNT(*) AS reaction_count, -- Count all reactions
    posts.caption,  -- Get content from the POSTS table
    posts.created_at AS post_date, -- Get created_at from the POSTS table
    users.username AS post_author -- Get username from the USERS table
FROM reactions -- Start with reactions table
JOIN posts ON reactions.post_id = posts.id -- Join posts table, matching IDs
JOIN users ON posts.user_id = users.id -- Join users table, matching IDs
GROUP BY reactions.post_id, posts.caption, posts.created_at, users.username
ORDER BY reaction_count DESC
LIMIT 1;

-- ===================== BONUS FROM 10b =======================
-- Try to simplify the code with aliases
SELECT 
    r.post_id,
    COUNT(*) AS reaction_count,
    p.caption,
    p.created_at AS post_date,
    u.username AS post_author
FROM reactions r  -- Sets reactions to alias r
JOIN posts p ON r.post_id = p.id -- Sets posts to alias p
JOIN users u ON p.user_id = u.id -- Sets users to alias u
GROUP BY r.post_id, p.caption, p.created_at, u.username
ORDER BY reaction_count DESC
LIMIT 1;