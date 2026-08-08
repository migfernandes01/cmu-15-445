WITH awards_players AS (
    SELECT ap.playerID,
           count(DISTINCT ap.yearID) AS award_years
    FROM awardsplayers ap
    INNER JOIN leagues l ON l.lgID = ap.lgID
    WHERE l.active
      AND ap.yearID > 1999
      AND ap.awardID = 'Gold Glove'
    GROUP BY ap.playerID
),
player_team_batting AS (
    SELECT playerID,
           teamID,
           sum(G_batting) AS g_batting
    FROM appearances
    WHERE yearID > 1999
    GROUP BY playerID, teamID
),
batting_team_average AS (
    SELECT teamID,
           avg(g_batting) AS avg_g_batting
    FROM player_team_batting
    GROUP BY teamID
)
SELECT p.nameGiven,
    ptb.teamID,
    aw.award_years
FROM player_team_batting ptb
JOIN awards_players aw       ON aw.playerID = ptb.playerID
JOIN batting_team_average bta ON bta.teamID = ptb.teamID
JOIN people p                ON p.playerID = ptb.playerID
WHERE ptb.g_batting > bta.avg_g_batting
ORDER BY aw.award_years DESC, p.nameGiven
LIMIT 10;
