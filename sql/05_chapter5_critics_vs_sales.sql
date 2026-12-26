
-- ============================================================
-- Chapter 5 - Critics vs Commercial Success
-- ============================================================

-- Critic Score vs Total Sales

SELECT
    title,
    genre,
    critic_score,
    total_sales
FROM video_games
WHERE critic_score IS NOT NULL
  AND total_sales IS NOT NULL;

---------------------------------------------------------------

-- Blockbuster Masterpieces

SELECT
    title,
    genre,
    critic_score,
    total_sales
FROM video_games
WHERE critic_score >= 9
  AND total_sales >= 10
ORDER BY total_sales DESC;

---------------------------------------------------------------

-- Critical Darlings

SELECT
    title,
    genre,
    critic_score,
    total_sales
FROM video_games
WHERE critic_score >= 9.5
  AND total_sales < 0.5
ORDER BY critic_score DESC;

---------------------------------------------------------------

-- Pearson Correlation

SELECT
    corr(critic_score, total_sales) AS correlation
FROM video_games
WHERE critic_score IS NOT NULL
  AND total_sales IS NOT NULL;

---------------------------------------------------------------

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
