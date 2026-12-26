
-- Chapter 5 - Critics vs. Sales

-- [Keep your existing Chapter 5 queries here]


-- Titles with Critic Scores and at Least 1 Million Sales
-- Export this result as chapter5_critic_vs_sales.csv
SELECT
    title,
    critic_score,
    total_sales
FROM video_games
WHERE critic_score IS NOT NULL
  AND total_sales IS NOT NULL
  AND total_sales >= 1
ORDER BY total_sales DESC;
