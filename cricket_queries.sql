-- cricket_queries.sql
-- AS3 queries pasted from `queries.txt` (Assignment 3) - exact contents

-- 1
-- Find the details of the Player(Id,name,Runs) who scored highest runs in a
-- single match(Id) in each format(ODI,T20,Test).
SELECT
    p.ID AS Player_ID,
    p.Name AS Player_Name,
    m.Format,
    pms.Match_id,
    pms.Runs
FROM Player_match_stats pms
JOIN `Match` m ON pms.Match_id = m.Match_id
JOIN Player p ON p.ID = pms.player_id
WHERE (m.Format, pms.Runs) IN (
    SELECT
        m2.Format,
        MAX(pms2.Runs)
    FROM Player_match_stats pms2
    JOIN `Match` m2 ON pms2.Match_id = m2.Match_id
    GROUP BY m2.Format
);


-- 2
-- Find the Players(Id,Name) who Averages at least 35 in all three formats.
SELECT
    p.ID AS Player_ID,
    p.Name AS Player_Name
FROM Player p
WHERE p.ID IN (
    SELECT player_id
    FROM (
        SELECT
            pms.player_id,
            m.Format,
            SUM(pms.Runs) * 1.0 / COUNT(DISTINCT pms.Match_id) AS Avg_Runs
        FROM Player_match_stats pms
        JOIN `Match` m ON pms.Match_id = m.Match_id
        GROUP BY pms.player_id, m.Format
    ) AS FormatAverages
    GROUP BY player_id
    HAVING COUNT(*) = 3
       AND MIN(Avg_Runs) >= 35
);


-- 3
-- Find the players(Id,Name) Who participated in every tournament(at least one
-- match played).
SELECT
    p.ID AS Player_ID,
    p.Name AS Player_Name
FROM Player p
WHERE NOT EXISTS (
    SELECT t.tournament_id
    FROM Tournament t
    WHERE NOT EXISTS (
        SELECT *
        FROM consists_of c
        JOIN Player_match_stats pms ON c.Match_id = pms.Match_id
        WHERE c.tournament_id = t.tournament_id
          AND pms.player_id = p.ID
    )
);


-- 4
-- Find the Highest run getter(Id,Name,runs) details in each
-- tournament(Id,Name).
SELECT
    t.tournament_id,
    t.Name AS Tournament_Name,
    bs.Format,
    p.ID AS Player_ID,
    p.Name AS Player_Name,
    MAX(bs.Runs) AS Highest_Runs
FROM
    Tournament t
JOIN
    has_batting_stats_tournament hbst ON t.tournament_id = hbst.tournament_id
JOIN
    Batting_stats bs ON hbst.Batting_id = bs.Batting_id
JOIN
    Player p ON hbst.player_id = p.ID
GROUP BY
    t.tournament_id, t.Name, bs.Format, p.ID, p.Name
HAVING
    MAX(bs.Runs) = (
        SELECT MAX(bs2.Runs)
        FROM has_batting_stats_tournament hbst2
        JOIN Batting_stats bs2 ON hbst2.Batting_id = bs2.Batting_id
        WHERE hbst2.tournament_id = t.tournament_id AND bs2.Format = bs.Format
    )
ORDER BY
    t.tournament_id ASC, bs.Format ASC;


-- 5
-- List all the Matches where both teams scored more than 200.
SELECT
    Match_id,
    Date,
    Score1,
    Score2
FROM
    `Match`
WHERE
    Score1 > 200 AND Score2 > 200;


-- 6
-- Find all the players who played in at least one match in the 2023 world cup for
-- India.
SELECT DISTINCT p.Name AS Player_Name
FROM Player p
JOIN plays_for pf ON p.ID = pf.ID
JOIN plays_in_match pim ON p.ID = pim.ID
JOIN consists_of co ON pim.Match_id = co.Match_id
JOIN Tournament t ON co.tournament_id = t.tournament_id
WHERE pf.Team_Name = 'India'
  AND t.Name = 'ICC Cricket World Cup'
  AND t.Year = 2023;

