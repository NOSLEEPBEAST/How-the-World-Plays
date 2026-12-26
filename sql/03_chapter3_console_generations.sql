
-- Chapter 3 - Console Generations

-- Best Selling Genre by Console
SELECT
    console,
    genre,
    ROUND(SUM(total_sales)::numeric, 2) AS total_sales
FROM video_games
WHERE total_sales IS NOT NULL
GROUP BY console, genre
ORDER BY console, total_sales DESC;


-- Total Console Sales
SELECT
    console,
    ROUND(SUM(total_sales)::numeric, 2) AS total_sales
FROM video_games
GROUP BY console
ORDER BY total_sales DESC;


-- Total Games Released by Console
SELECT
    console,
    COUNT(*) AS total_games
FROM video_games
GROUP BY console
ORDER BY total_games DESC;


-- Console Sales by Release Year
-- Export this result as chapter3_console_generations.csv
SELECT
    EXTRACT(YEAR FROM vg.release_date) AS market_year,
    cl.launch_year,
    vg.console,
    ROUND(SUM(vg.total_sales)::numeric, 2) AS total_sales
FROM video_games vg
JOIN (
    SELECT
        console,
        MIN(EXTRACT(YEAR FROM release_date)) AS launch_year
    FROM video_games
    WHERE release_date IS NOT NULL
    GROUP BY console
) cl ON vg.console = cl.console
WHERE vg.release_date IS NOT NULL
  AND vg.total_sales IS NOT NULL
  AND vg.console IN ('PS', 'PS2', 'PS3', 'PS4', 'XB', 'X360', 'XOne', 'GC', 'Wii')
GROUP BY market_year, cl.launch_year, vg.console
ORDER BY market_year, total_sales DESC;
