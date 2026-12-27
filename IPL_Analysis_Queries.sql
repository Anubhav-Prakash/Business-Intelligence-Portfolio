/*
  IPL (2008-2025) Analysis — SQL Validation & Analytical Queries
  Database: IPL_Analytics (SQL Server / T-SQL)

  Scope: Intentionally scoped to mirror a real-world BI workflow—schema verification
  (01-04), core Power BI dashboard logic (05-07), analytical window functions (08-10),
  and pre-visualization data quality checks (11).
*/ 

-- Queries:
-- 01. See everything in INFORMATION_TABLES to confirm the tables exist in the database
-- 02. Check all 4 table in dbo
-- 03. Same list, just table names
-- 04. Same list, sorted alphabetically
-- 05. Total Fours Leader (Most Fours in Season + Image)
-- 06. Total sixes Leader (Most Sixes in Season + Image)
-- 07. Points Table (Logo, Teams, Played, Won, Lost NR, Tie, Total Points)
-- 08. Window Function: Dense_Rank() - Top 3 Run scorer per Season (All Seasons 2008 - 2025)
-- 09. Window Function: LAG() - Year - Over - Year (YOY) Growth in Total Sixes
-- 10. Window Function: Runnnig Total (Cumulative Score by Over)
-- 11. Data Quality and Anomaly Check: Duplicate Matches and NULL Winners (All Seasons 2008 -2025

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

USE IPL_Analytics;
GO

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 01. See everything in INFORMATION_TABLES to confirm the tables exist in the database

SELECT * FROM INFORMATION_SCHEMA.TABLES;

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 02. Check all 4 table in dbo

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
AND TABLE_SCHEMA ='dbo';

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 03. Same list, just table names

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
AND TABLE_SCHEMA ='dbo';

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 04. Same list, sorted alphabetically

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
AND TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 05. Total Fours Leader (Most Fours in Season + Image)

SELECT TOP 1
    b.batter AS player_name,
    COUNT(*) AS total_fours,
    MAX(b.team_batting) AS team_name,
    p.player_image
FROM ball_by_ball_data b
LEFT JOIN dbo.[players-data-updated] p
    ON p.player_name = b.batter
WHERE b.season_id = 2015
  AND b.batter_runs = 4
GROUP BY b.batter, p.player_image
ORDER BY total_fours DESC;

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 06. Total sixes Leader (Most Sixes in Season + Image)

SELECT TOP 1
    b.batter AS player_name,
    COUNT(*) AS total_sixes,
    MAX(b.team_batting) AS team_name,
    p.player_image
FROM dbo.ball_by_ball_data b
LEFT JOIN dbo.[players-data-updated] p
    ON p.player_name = b.batter
WHERE b.season_id = 2015
  AND b.batter_runs = 6
GROUP BY b.batter, p.player_image
ORDER BY total_sixes DESC;

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 07. Points Table (Logo, Teams, Played, Won, Lost NR, Tie, Total Points)

WITH ALLTeamsMatches AS (
    SELECT
    m.season_id,
    m.team1 AS team_name,
    m.match_winner,
    m.result
FROM dbo.ipl_matches_data m
WHERE m.season_id = 2015

UNION ALL

SELECT
    m.season_id,
    m.team2 AS team_name,
    m.match_winner,
    m.result
FROM dbo.ipl_matches_data m
WHERE m.season_id = 2015
)
SELECT
    t.image_url AS logo,
    a.team_name,
    COUNT(*) AS played,
    SUM(CASE WHEN a.match_winner = a.team_name THEN 1 ELSE 0 END) AS won,
    SUM(CASE 
            WHEN a.match_winner IS NOT NULL 
            AND a.match_winner <> a.team_name
            AND ISNULL(a.result,'') NOT IN('tie', 'noresult')
            THEN 1 
            ELSE 0
    END) AS lost,
SUM( CASE WHEN a.result = 'no result' THEN 1 ELSE 0
END) AS nr,
SUM( CASE WHEN a.result = 'tie' THEN 1 ELSE 0
END) AS tie,
SUM(CASE WHEN a.match_winner = a.team_name THEN 2 
WHEN a.result IN ('no result', 'tie') THEN 1 ELSE 0 END) AS total_points
FROM ALLTeamsMatches a
LEFT JOIN dbo.teams_data t
    ON t.team_name = a.team_name
GROUP BY t.image_url, a.team_name
ORDER BY total_points DESC, won DESC, lost ASC;

-- -------------------------------------------------- BREAK --------------------------------------------------------- --

-- 08. Window Function: DENSE_RRANK() - Top 3 Run Scorers per Season (All Seasons 2008 - 2025)

WITH SeasonRuns AS (
    SELECT
        season_id,
        batter,
        SUM(batter_runs) AS total_runs
    FROM dbo.ball_by_ball_data
    GROUP BY season_id, batter
),
RankedBatters AS (
    SELECT
        season_id,
        batter,
        total_runs,
        DENSE_RANK() OVER (PARTITION BY season_id ORDER BY total_runs DESC) AS run_rank
    FROM SeasonRuns
)
SELECT
    season_id,
    run_rank,
    batter,
    total_runs
FROM RankedBatters
WHERE run_rank <= 3
ORDER BY season_id DESC, run_rank ASC;

-- -------------------------------------------------- BREAK -------------------------------------------------------- ---

-- 09. Window Functoin: LAG() - Year - Over - Year (YoY) Growth in Total Sixes

WITH SeasonSixes AS (
    SELECT
        season_id,
        COUNT(*) AS total_sixes
    FROM dbo.ball_by_ball_data
    WHERE batter_runs = 6
    GROUP BY season_id
)
SELECT
    season_id,
    total_sixes,
    LAG(total_sixes) OVER (ORDER BY season_id) AS prev_season_sixes,
    total_sixes - LAG(total_sixes) OVER (ORDER BY season_id) AS yoy_change,
    ROUND(
        100.0 * (total_sixes - LAG(total_sixes) OVER (ORDER BY season_id))
        / NULLIF(LAG(total_sixes) OVER (ORDER BY season_id), 0),
        2
    ) AS yoy_pct_change
FROM SeasonSixes
ORDER BY season_id DESC;

---------------------------------------------------- BREAK -----------------------------------------------------------

-- 10. Window Function: Runnnig Total (Cumulative Score by Over)

WITH MatchRuns AS (
    SELECT
        match_id,
        over_number,
        SUM(total_runs) AS runs_in_over
    FROM dbo.ball_by_ball_data
    WHERE season_id = 2015
      AND innings = 1
    GROUP BY match_id, over_number
)
SELECT TOP 40
    match_id,
    over_number,
    runs_in_over,
    SUM(runs_in_over) OVER (
        PARTITION BY match_id
        ORDER BY over_number
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_score
FROM MatchRuns
ORDER BY match_id, over_number;

---------------------------------------------------- BREAK -----------------------------------------------------------

-- 11. Data Quality and Anomaly Check: Duplicate Matches and NULL Winners (All Seasons 2008 -2025)

SELECT
    'Duplicate match_id rows' AS check_name,
    COUNT(*) AS issue_count
FROM(
     SELECT match_id FROM dbo.ipl_matches_data
     GROUP BY match_id
        HAVING COUNT(*) > 1
)d

UNION ALL

SELECT
'Matches witth NULL winner' AS check_name,
    COUNT(*) AS issue_count
FROM dbo.ipl_matches_data
WHERE match_winner IS NULL

UNION ALL

SELECT
'Ball-by-ball rows missing batter' AS check_name,
COUNT(*) AS issue_count
FROM dbo.ball_by_ball_data
WHERE batter IS NULL

UNION ALL

SELECT
'Players missing image URL' AS check_name,
COUNT(*) AS issue_count
FROM dbo.[players-data-updated]
WHERE player_image IS NULL OR LTRIM(RTRIM(player_image)) = '';

-----------------------------------------------------END------------------------------------------------------------------