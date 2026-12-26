
# How the World Plays

### Video game sales by region, genre, console and publisher

<p align="center">
  <img src="docs/Dashboard_Overview.png" alt="How the World Plays dashboard preview" width="100%">
</p>

## Overview

**How the World Plays** is an editorial-style data visualization project built on the VGChartz 2024 video game dataset. Five chapters, each with one question, move from sales over time to regional preferences, consoles, publishers and critic scores.

The workflow is SQL (PostgreSQL) for the analysis, one CSV file per chapter as the bridge, and Tableau Public for the dashboard. The layout was planned beforehand as a wireframe in Figma (`docs/How_The_World_Plays_Wireframe.png`).

**Explore the interactive dashboard:** [How the World Plays — Tableau Public](https://public.tableau.com/app/profile/ezequiel.gonzalez6062/viz/HowtheWorldPlays/Chapter1Dashboard)

Everything in this README describes the **dataset**, not the whole industry: sales figures exist for only part of the records (see [Dataset](#dataset) and [Limitations](#limitations)).

## Chapters and the files behind them

| Chapter | Question | SQL | Data used by the dashboard | Tableau worksheet |
| --- | --- | --- | --- | --- |
| 1 | Which year records the highest sales in the dataset, and how does that compare with release volume? | `sql/01_chapter1_golden_era.sql` | `chapter1_timeline.csv.csv` (sales and titles by release year); the sales timeline also reads `video_games_processed.csv.csv` directly | Chapter 1 - Games Released, Chapter 1 - Sales Timeline |
| 2 | How do gaming preferences differ across global regions? | `sql/02_chapter2_regional_preferences.sql` | `chapter2_regional_heatmap.csv.csv` | Chapter 2 - Heatmap |
| 3 | How did sales evolve across console generations? | `sql/03_chapter3_console_generations.sql` | `chapter3_console_generations.csv.csv` | Chapter 3 - Stacked Area Chart |
| 4 | Do all successful publishers follow the same strategy? | `sql/04_chapter4_publishers.sql` | `chapter4_publisher_landscape.csv.csv` | Chapter 4 - Publisher Landscape |
| 5 | Do great games always become best-selling games? | `sql/05_chapter5_critics_vs_sales.sql` | `chapter5_critic_vs_sales.csv.csv` | Chapter 5 - Critical Acclaim vs Commercial Success |

How each chapter file relates to the SQL (checked against a PostgreSQL 16 table built from `video_games_processed.csv.csv`):

* **Chapter 1:** the two queries in the SQL file (sales by release year, titles by release year) give the values in `chapter1_timeline.csv.csv`.
* **Chapter 2:** the query gives each genre's share of North America, Japan, Europe & Africa and rest-of-world sales. The CSV holds the same figures in long format (genre, region, market share).
* **Chapter 3:** `chapter3_console_generations.csv.csv` holds total sales by console and release year (`market_year`) for nine consoles: PS, PS2, PS3, PS4, XB, X360, XOne, GC and Wii. Its 96 rows match the sum of `total_sales` by console and release year. The final query in `sql/03_chapter3_console_generations.sql` generates this file. The other three queries cover best-selling genre by console, total sales by console and number of titles by console.
* **Chapter 4:** the file holds the 20 publishers with the highest total sales among those with at least 20 titles with sales data (first query of the SQL file). The second query (publisher quality overview) has no CSV.
* **Chapter 5:** `chapter5_critic_vs_sales.csv.csv` holds the 762 titles with a critic score and at least 1 million copies sold. The final query in `sql/05_chapter5_critics_vs_sales.sql` applies the `total_sales >= 1` filter and generates this file. The other four queries cover critic scores versus sales, blockbuster masterpieces, critical darlings and Pearson correlation.

## Dataset

| Attribute | Value |
| --- | --- |
| Source | VGChartz, 2024 file |
| Rows | 64,016 (39,798 distinct titles; one row per title and platform) |
| Release dates | 1971-2024; 7,051 rows have no release date |
| Rows with sales figures | 18,922 (29.6%) |
| Rows with critic score | 6,678 (10.4%); 4,126 rows have both score and sales |
| Years covered by the sales series | 1977-2020 |
| Platforms / genres | 81 / 20 |
| Sales unit | Millions of copies (total, North America, Japan, Europe & Africa, rest of world) |

`data/raw/vg_data_dictionary.csv` describes the 14 fields. `data/processed/video_games_processed.csv.csv` contains the same 64,016 rows as the raw file, with a semicolon delimiter and one corrected developer name.

## Key findings

All figures come from the files in this repository and refer to titles with the relevant data.

* **2008 is the year with the highest sales in the dataset** (538.1M copies), ahead of 2009 (495.4M). 2009 has more titles than 2008: 4,360 against 2,936 (1,753 against 1,626 among titles with sales).
* **Japan's largest genre is Role-Playing** (18.98% of Japanese sales; about 5% elsewhere). **Shooter is 4.94% of sales in Japan, against 15.79% in North America and 16.94% in Europe & Africa.** In North America, Europe & Africa and the rest of the world, Sports and Action lead and Shooter is third.
* **Best-selling console-genre combinations:** PS2 Sports (266.4M), X360 Shooter (231.4M) and PS3 Action (191.7M). In the chapter 3 file, total sales by console are PS2 1,025.4M, X360 859.4M, PS3 839.0M, PS 546.2M, PS4 539.9M, Wii 458.9M, XOne 269.0M, XB 232.0M and GC 119.3M.
* **Rockstar Games has the highest average sales per title** among the 137 publishers with at least 20 titles with sales: 2.58M across 93 titles. The next is Microsoft Studios, with 1.35M.
* **Critic scores and sales show a weak positive association**: r = 0.28 across the 4,126 titles with both values, and r = 0.25 in the 762 titles of the chapter 5 file. The data show association only.

## Repository structure

```text
How-the-World-Plays/
|
+-- README.md
|
+-- data/
|   +-- raw/
|   |   +-- vgchartz-2024.csv                 original file (comma-separated)
|   |   +-- vg_data_dictionary.csv            description of the 14 fields
|   +-- processed/
|       +-- video_games_processed.csv.csv     full dataset, semicolon-separated
|       +-- chapter1_timeline.csv.csv          chapter 1 data
|       +-- chapter2_regional_heatmap.csv.csv  chapter 2 data
|       +-- chapter3_console_generations.csv.csv  chapter 3 data
|       +-- chapter4_publisher_landscape.csv.csv  chapter 4 data
|       +-- chapter5_critic_vs_sales.csv.csv   chapter 5 data
|
+-- sql/
|   +-- 01_chapter1_golden_era.sql
|   +-- 02_chapter2_regional_preferences.sql
|   +-- 03_chapter3_console_generations.sql
|   +-- 04_chapter4_publishers.sql
|   +-- 05_chapter5_critics_vs_sales.sql
|
+-- tableau/twb/
|   +-- How the World Plays.twb               Tableau workbook (6 worksheets, 1 dashboard)
|   +-- ~How the World Plays__*.twbr          temporary files generated by Tableau
|
+-- docs/
|   +-- How_The_World_Plays_Wireframe.png     Figma wireframe
|   +-- Dashboard_Overview.png                preview used above
|   +-- Dashboard_Hero.png, Dashboard_Ending.png
|   +-- Dashboard_Chapter1.png ... 5.png      chapter screenshots
|   +-- Dashboard_Chapter1-2.png ... 5-5.png  second screenshot of each chapter
|
+-- exports/
    +-- How_The_World_Plays_CaseStudy.pdf     case study document
```

The `.csv.csv` double extension is intentional: the Tableau workbook references the files with those names, so they were kept.

## How to explore

1. **Without installing anything:** the screenshots in `docs/` show every chapter, and `exports/How_The_World_Plays_CaseStudy.pdf` is the written case study.
2. **The SQL:** each file in `sql/` is one chapter. They are PostgreSQL queries on a table named `video_games` (see below).
3. **The Tableau workbook:** `tableau/twb/How the World Plays.twb` was saved with Tableau 2026.2 (build 20262.26.0603.1643). It reads the six chapter CSV files and `video_games_processed.csv.csv`, all from `data/processed/`.

## Reproducibility

**Explorable with the files included:** screenshots, case study PDF, workbook, data and SQL.

**The SQL can be run only after creating the table.** The repository has no script that creates or loads `video_games`. The queries use these columns: `title`, `console`, `genre`, `publisher`, `critic_score`, `total_sales`, `na_sales`, `jp_sales`, `pal_sales`, `other_sales` and `release_year`. The processed CSV has the first ten but not `release_year`; it has `release_date`, from which the year can be derived.

With a table built that way from `video_games_processed.csv.csv` (header row, semicolon delimiter), all five SQL files ran without errors on PostgreSQL 16.16. The queries reproduce the chapter 1, 2, 3, 4 and 5 CSV files. Table creation was performed for this check and is not included in the repository.

**Not fully reproducible from the repository:**
* The original download location of the VGChartz file is not recorded, so the source file cannot be independently retrieved from its original location.

**Tableau connections.** The workbook stores absolute paths from the author's computer (a `Desktop/How the World Plays/data/processed` folder and an older `Desktop/video_game_market/data/processed` folder). On another computer Tableau has to be pointed to `data/processed/`. The author reports that the workbook works with the files in this folder and with their double extension; this was not tested here, because Tableau Desktop was not available.

## Limitations

* **Sales coverage is partial.** Only 18,922 of 64,016 rows (29.6%) have sales figures. The sales series, regional shares and console and publisher rankings use those rows. Results describe this dataset (VGChartz estimates), not the whole video game market.
* **Critic scores are scarcer.** 6,678 rows have a score and 4,126 have both score and sales. The chapter 5 file covers only the 762 titles that sold at least 1M copies.
* **Release dates.** 7,051 rows have no release date and cannot appear in year-based charts. The 1971-2024 range refers to release dates; the sales series runs from 1977 to 2020.
* **Rows are platform releases.** A game released on several platforms appears once per platform, so counts are not counts of unique games.
* **Chapter 3 `launch_year`.** In the chapter 3 file, `launch_year` is the earliest release year found for each console in the dataset. For PS (1986), PS3 (2000) and Wii (2000) it differs from the first year with sales (1994, 2006 and 2006): those rows come from titles with dates such as 1986-01-01 or 2000-12-31 that precede the real launch. Charts that use `launch_year` for those three consoles inherit that offset.
* **Chapter 3 coverage.** It includes nine consoles, not every platform in the dataset.
* **Association, not causation.** The critic-score and sales figures describe a relationship; they do not explain it.
* **Supporting materials.** The case study PDF, dashboard text and screenshots were created separately. Their descriptions may use broader wording than the findings verified against the repository data. The figures and interpretations in this README reflect the analysis documented here.

## Author

**Ezequiel Gonzalez**, junior data and reporting analyst (Diplomatura en Bases de Datos, UTN FRBA).

* GitHub: https://github.com/NOSLEEPBEAST
* LinkedIn: https://www.linkedin.com/in/ezequiel-gonzalez-data/

