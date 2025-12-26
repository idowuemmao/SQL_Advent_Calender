-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

WITH completed_goal_per_user AS (
  SELECT user_id, user_type, COUNT(goal_id) as no_of_goal
FROM user_goals
WHERE goal_status = 'Completed'
GROUP BY user_id, user_type
)
SELECT user_type, ROUND(AVG(no_of_goal), 2) AS avg_compl_goal
FROM completed_goal_per_user
GROUP BY user_type
