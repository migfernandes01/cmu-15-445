with pa_players AS (
    SELECT
        p.playerID,
        p.nameFirst || ' (' || p.nameGiven || ') '  || p.nameLast AS name
    FROM collegeplaying cp
    INNER JOIN people p ON cp.playerID = p.playerID
    INNER JOIN schools s ON cp.schoolID = s.schoolID
    WHERE s.state = 'PA'
)
SELECT p.name as name, a.HR as max_hr_appearance
FROM pa_players p
INNER JOIN appearances a ON p.playerID = a.playerID
GROUP BY ALL
ORDER BY a.hr DESC, p.name
LIMIT 10;
