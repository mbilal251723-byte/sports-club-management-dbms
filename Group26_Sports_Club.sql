
USE master;
GO
IF DB_ID('DUET_Group26_SportsClub') IS NULL
    EXEC ('CREATE DATABASE DUET_Group26_SportsClub');
GO
USE DUET_Group26_SportsClub;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF OBJECT_ID('dbo.Teams', 'U') IS NULL
BEGIN
    BEGIN TRANSACTION;
    CREATE TABLE dbo.Teams (
        TeamID int PRIMARY KEY,
        TeamName varchar(80) NOT NULL UNIQUE,
        District varchar(50) NOT NULL
    );

    CREATE TABLE dbo.Players (
        PlayerID int PRIMARY KEY,
        PlayerName varchar(80) NOT NULL,
        TeamID int NOT NULL REFERENCES dbo.Teams(TeamID),
        ShirtNumber int NOT NULL CHECK (ShirtNumber BETWEEN 1 AND 99),
        Position varchar(20) NOT NULL CHECK (Position IN ('Goalkeeper','Defender','Forward')),
        UNIQUE (TeamID, ShirtNumber)
    );

    CREATE TABLE dbo.Tournaments (
        TournamentID int PRIMARY KEY,
        TournamentName varchar(80) NOT NULL UNIQUE,
        StartDate date NOT NULL,
        EndDate date NOT NULL,
        CHECK (EndDate >= StartDate)
    );

    CREATE TABLE dbo.Venues (
        VenueID int PRIMARY KEY,
        VenueName varchar(80) NOT NULL UNIQUE,
        Capacity int NOT NULL CHECK (Capacity > 0)
    );

    CREATE TABLE dbo.Registrations (
        TournamentID int NOT NULL REFERENCES dbo.Tournaments(TournamentID),
        TeamID int NOT NULL REFERENCES dbo.Teams(TeamID),
        RegisteredOn date NOT NULL,
        PRIMARY KEY (TournamentID, TeamID)
    );

    CREATE TABLE dbo.Matches (
        MatchID int PRIMARY KEY,
        TournamentID int NOT NULL,
        HomeTeamID int NOT NULL,
        AwayTeamID int NOT NULL,
        VenueID int NOT NULL REFERENCES dbo.Venues(VenueID),
        Kickoff datetime2(0) NOT NULL,
        CHECK (HomeTeamID <> AwayTeamID),
        UNIQUE (VenueID, Kickoff),
        FOREIGN KEY (TournamentID, HomeTeamID) REFERENCES dbo.Registrations(TournamentID, TeamID),
        FOREIGN KEY (TournamentID, AwayTeamID) REFERENCES dbo.Registrations(TournamentID, TeamID)
    );

    CREATE TABLE dbo.Results (
        MatchID int PRIMARY KEY REFERENCES dbo.Matches(MatchID),
        HomeGoals int NOT NULL CHECK (HomeGoals >= 0),
        AwayGoals int NOT NULL CHECK (AwayGoals >= 0),
        RecordedAt datetime2(0) NOT NULL DEFAULT SYSUTCDATETIME()
    );

    INSERT INTO dbo.Teams (TeamID, TeamName, District) VALUES
        (1, 'Gulshan Falcons', 'Gulshan'),
        (2, 'Clifton United', 'Clifton'),
        (3, 'Lyari Stars', 'Lyari'),
        (4, 'Malir Rovers', 'Malir'),
        (5, 'Saddar Athletic', 'Saddar'),
        (6, 'Korangi Lions', 'Korangi'),
        (7, 'Nazimabad Rangers', 'Nazimabad'),
        (8, 'Landhi City', 'Landhi'),
        (9, 'Keamari Mariners', 'Keamari'),
        (10, 'Orangi Eagles', 'Orangi');

    INSERT INTO dbo.Players (PlayerID, PlayerName, TeamID, ShirtNumber, Position) VALUES
        (1, 'Saad Khan', 1, 1, 'Goalkeeper'),
        (2, 'Haris Khan', 2, 1, 'Goalkeeper'),
        (3, 'Ali Khan', 3, 1, 'Goalkeeper'),
        (4, 'Bilal Khan', 4, 1, 'Goalkeeper'),
        (5, 'Arham Khan', 5, 1, 'Goalkeeper'),
        (6, 'Hamza Khan', 6, 1, 'Goalkeeper'),
        (7, 'Sami Khan', 7, 1, 'Goalkeeper'),
        (8, 'Asad Khan', 8, 1, 'Goalkeeper'),
        (9, 'Fahad Khan', 9, 1, 'Goalkeeper'),
        (10, 'Zain Khan', 10, 1, 'Goalkeeper'),
        (11, 'Saad Ahmed', 1, 5, 'Defender'),
        (12, 'Haris Ahmed', 2, 5, 'Defender'),
        (13, 'Ali Ahmed', 3, 5, 'Defender'),
        (14, 'Bilal Ahmed', 4, 5, 'Defender'),
        (15, 'Arham Ahmed', 5, 5, 'Defender'),
        (16, 'Hamza Ahmed', 6, 5, 'Defender'),
        (17, 'Sami Ahmed', 7, 5, 'Defender'),
        (18, 'Asad Ahmed', 8, 5, 'Defender'),
        (19, 'Fahad Ahmed', 9, 5, 'Defender'),
        (20, 'Zain Ahmed', 10, 5, 'Defender'),
        (21, 'Saad Malik', 1, 9, 'Forward'),
        (22, 'Haris Malik', 2, 9, 'Forward'),
        (23, 'Ali Malik', 3, 9, 'Forward'),
        (24, 'Bilal Malik', 4, 9, 'Forward'),
        (25, 'Arham Malik', 5, 9, 'Forward'),
        (26, 'Hamza Malik', 6, 9, 'Forward'),
        (27, 'Sami Malik', 7, 9, 'Forward'),
        (28, 'Asad Malik', 8, 9, 'Forward'),
        (29, 'Fahad Malik', 9, 9, 'Forward'),
        (30, 'Zain Malik', 10, 9, 'Forward');

    INSERT INTO dbo.Tournaments (TournamentID, TournamentName, StartDate, EndDate) VALUES
        (1, 'Gulshan Football Cup', '20260101', '20260121'),
        (2, 'Clifton Football Cup', '20260201', '20260221'),
        (3, 'Lyari Football Cup', '20260301', '20260321'),
        (4, 'Malir Football Cup', '20260401', '20260421'),
        (5, 'Saddar Football Cup', '20260501', '20260521'),
        (6, 'Korangi Football Cup', '20260601', '20260621'),
        (7, 'Nazimabad Football Cup', '20260701', '20260721'),
        (8, 'Landhi Football Cup', '20260801', '20260821'),
        (9, 'Keamari Football Cup', '20260901', '20260921'),
        (10, 'Orangi Football Cup', '20261001', '20261021');

    INSERT INTO dbo.Venues (VenueID, VenueName, Capacity) VALUES
        (1, 'Gulshan Football Ground', 450),
        (2, 'Clifton Football Ground', 600),
        (3, 'Lyari Football Ground', 750),
        (4, 'Malir Football Ground', 900),
        (5, 'Saddar Football Ground', 1050),
        (6, 'Korangi Football Ground', 1200),
        (7, 'Nazimabad Football Ground', 1350),
        (8, 'Landhi Football Ground', 1500),
        (9, 'Keamari Football Ground', 1650),
        (10, 'Orangi Football Ground', 1800);

    INSERT INTO dbo.Registrations (TournamentID, TeamID, RegisteredOn) VALUES
        (1, 1, '20251223'),
        (1, 2, '20251223'),
        (1, 3, '20251223'),
        (2, 2, '20260123'),
        (2, 3, '20260123'),
        (2, 4, '20260123'),
        (3, 3, '20260223'),
        (3, 4, '20260223'),
        (3, 5, '20260223'),
        (4, 4, '20260323'),
        (4, 5, '20260323'),
        (4, 6, '20260323'),
        (5, 5, '20260423'),
        (5, 6, '20260423'),
        (5, 7, '20260423'),
        (6, 6, '20260523'),
        (6, 7, '20260523'),
        (6, 8, '20260523'),
        (7, 7, '20260623'),
        (7, 8, '20260623'),
        (7, 9, '20260623'),
        (8, 8, '20260723'),
        (8, 9, '20260723'),
        (8, 10, '20260723'),
        (9, 9, '20260823'),
        (9, 10, '20260823'),
        (9, 1, '20260823'),
        (10, 10, '20260923'),
        (10, 1, '20260923'),
        (10, 2, '20260923');

    INSERT INTO dbo.Matches (MatchID, TournamentID, HomeTeamID, AwayTeamID, VenueID, Kickoff) VALUES
        (1, 1, 1, 2, 1, '2026-01-05T16:00:00'),
        (2, 1, 2, 3, 2, '2026-01-12T16:00:00'),
        (3, 1, 3, 1, 3, '2026-01-19T16:00:00'),
        (4, 2, 2, 3, 2, '2026-02-05T16:00:00'),
        (5, 2, 3, 4, 3, '2026-02-12T16:00:00'),
        (6, 2, 4, 2, 4, '2026-02-19T16:00:00'),
        (7, 3, 3, 4, 3, '2026-03-05T16:00:00'),
        (8, 3, 4, 5, 4, '2026-03-12T16:00:00'),
        (9, 3, 5, 3, 5, '2026-03-19T16:00:00'),
        (10, 4, 4, 5, 4, '2026-04-05T16:00:00'),
        (11, 4, 5, 6, 5, '2026-04-12T16:00:00'),
        (12, 4, 6, 4, 6, '2026-04-19T16:00:00'),
        (13, 5, 5, 6, 5, '2026-05-05T16:00:00'),
        (14, 5, 6, 7, 6, '2026-05-12T16:00:00'),
        (15, 5, 7, 5, 7, '2026-05-19T16:00:00'),
        (16, 6, 6, 7, 6, '2026-06-05T16:00:00'),
        (17, 6, 7, 8, 7, '2026-06-12T16:00:00'),
        (18, 6, 8, 6, 8, '2026-06-19T16:00:00'),
        (19, 7, 7, 8, 7, '2026-07-05T16:00:00'),
        (20, 7, 8, 9, 8, '2026-07-12T16:00:00'),
        (21, 7, 9, 7, 9, '2026-07-19T16:00:00'),
        (22, 8, 8, 9, 8, '2026-08-05T16:00:00'),
        (23, 8, 9, 10, 9, '2026-08-12T16:00:00'),
        (24, 8, 10, 8, 10, '2026-08-19T16:00:00'),
        (25, 9, 9, 10, 9, '2026-09-05T16:00:00'),
        (26, 9, 10, 1, 10, '2026-09-12T16:00:00'),
        (27, 9, 1, 9, 1, '2026-09-19T16:00:00'),
        (28, 10, 10, 1, 10, '2026-10-05T16:00:00'),
        (29, 10, 1, 2, 1, '2026-10-12T16:00:00'),
        (30, 10, 2, 10, 2, '2026-10-19T16:00:00');

    INSERT INTO dbo.Results (MatchID, HomeGoals, AwayGoals, RecordedAt) VALUES
        (1, 2, 1, '2026-01-05T14:00:00'),
        (2, 1, 1, '2026-01-12T14:00:00'),
        (3, 0, 2, '2026-01-19T14:00:00'),
        (4, 3, 0, '2026-02-05T14:00:00'),
        (5, 0, 0, '2026-02-12T14:00:00'),
        (6, 1, 2, '2026-02-19T14:00:00'),
        (7, 4, 1, '2026-03-05T14:00:00'),
        (8, 2, 1, '2026-03-12T14:00:00'),
        (9, 1, 1, '2026-03-19T14:00:00'),
        (10, 0, 2, '2026-04-05T14:00:00'),
        (11, 3, 0, '2026-04-12T14:00:00'),
        (12, 0, 0, '2026-04-19T14:00:00'),
        (13, 1, 2, '2026-05-05T14:00:00'),
        (14, 4, 1, '2026-05-12T14:00:00'),
        (15, 2, 1, '2026-05-19T14:00:00'),
        (16, 1, 1, '2026-06-05T14:00:00'),
        (17, 0, 2, '2026-06-12T14:00:00'),
        (18, 3, 0, '2026-06-19T14:00:00'),
        (19, 0, 0, '2026-07-05T14:00:00'),
        (20, 1, 2, '2026-07-12T14:00:00'),
        (21, 4, 1, '2026-07-19T14:00:00'),
        (22, 2, 1, '2026-08-05T14:00:00'),
        (23, 1, 1, '2026-08-12T14:00:00'),
        (24, 0, 2, '2026-08-19T14:00:00'),
        (25, 3, 0, '2026-09-05T14:00:00'),
        (26, 0, 0, '2026-09-12T14:00:00'),
        (27, 1, 2, '2026-09-19T14:00:00'),
        (28, 4, 1, '2026-10-05T14:00:00');
    COMMIT TRANSACTION;
END;
GO

-- Standings award three points for a win and one for a draw.
CREATE OR ALTER VIEW dbo.TeamStandings AS
WITH TeamScores AS (
    SELECT m.TournamentID, m.HomeTeamID AS TeamID, r.HomeGoals AS GoalsFor, r.AwayGoals AS GoalsAgainst
    FROM dbo.Matches AS m JOIN dbo.Results AS r ON r.MatchID = m.MatchID
    UNION ALL
    SELECT m.TournamentID, m.AwayTeamID, r.AwayGoals, r.HomeGoals
    FROM dbo.Matches AS m JOIN dbo.Results AS r ON r.MatchID = m.MatchID
)
SELECT reg.TournamentID, reg.TeamID, COUNT(s.TeamID) AS Played,
       SUM(CASE WHEN GoalsFor > GoalsAgainst THEN 1 ELSE 0 END) AS Wins,
       SUM(CASE WHEN GoalsFor = GoalsAgainst THEN 1 ELSE 0 END) AS Draws,
       SUM(CASE WHEN GoalsFor < GoalsAgainst THEN 1 ELSE 0 END) AS Losses,
       COALESCE(SUM(GoalsFor), 0) AS GoalsFor, COALESCE(SUM(GoalsAgainst), 0) AS GoalsAgainst,
       COALESCE(SUM(GoalsFor - GoalsAgainst), 0) AS GoalDifference,
       SUM(CASE WHEN GoalsFor > GoalsAgainst THEN 3 WHEN GoalsFor = GoalsAgainst THEN 1 ELSE 0 END) AS Points
FROM dbo.Registrations AS reg
LEFT JOIN TeamScores AS s ON s.TournamentID = reg.TournamentID AND s.TeamID = reg.TeamID
GROUP BY reg.TournamentID, reg.TeamID;
GO

-- Return one team's fixtures across all cups or within a selected cup.
CREATE OR ALTER PROCEDURE dbo.GetTeamFixtures
    @TeamID int,
    @TournamentID int = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT c.TournamentName, m.Kickoff, h.TeamName AS HomeTeam, a.TeamName AS AwayTeam,
           v.VenueName, r.HomeGoals, r.AwayGoals,
           CASE WHEN r.MatchID IS NULL THEN 'Awaiting result' ELSE 'Completed' END AS MatchStatus
    FROM dbo.Matches AS m
    JOIN dbo.Tournaments AS c ON c.TournamentID = m.TournamentID
    JOIN dbo.Teams AS h ON h.TeamID = m.HomeTeamID
    JOIN dbo.Teams AS a ON a.TeamID = m.AwayTeamID
    JOIN dbo.Venues AS v ON v.VenueID = m.VenueID
    LEFT JOIN dbo.Results AS r ON r.MatchID = m.MatchID
    WHERE (m.HomeTeamID = @TeamID OR m.AwayTeamID = @TeamID)
      AND (@TournamentID IS NULL OR m.TournamentID = @TournamentID)
    ORDER BY m.Kickoff, m.MatchID;
END;
GO

-- CRUD demonstration. A temporary roster entry is removed within the same transaction.
BEGIN TRANSACTION;
INSERT INTO dbo.Players (PlayerID, PlayerName, TeamID, ShirtNumber, Position)
VALUES (9001, 'Rehan Aslam', 1, 23, 'forward');
SELECT * FROM dbo.Players WHERE PlayerID = 9001;
UPDATE dbo.Players SET ShirtNumber = 24 WHERE PlayerID = 9001;
SELECT * FROM dbo.Players WHERE PlayerID = 9001;
DELETE FROM dbo.Players WHERE PlayerID = 9001;
SELECT COUNT(*) AS DemoPlayersRemaining FROM dbo.Players WHERE PlayerID = 9001;
rollback TRANSACTION;
GO

-- Report 1. October cup standings, including teams still waiting to play
SELECT t.TeamName, s.Played, s.Wins, s.Draws, s.Losses, s.GoalsFor,
       s.GoalsAgainst, s.GoalDifference, s.Points
FROM dbo.TeamStandings AS s JOIN dbo.Teams AS t ON t.TeamID = s.TeamID
WHERE s.TournamentID = 10
ORDER BY s.Points DESC, s.GoalDifference DESC, s.GoalsFor DESC, t.TeamName;

-- Report 2. Fixtures awaiting a result
SELECT m.Kickoff, h.TeamName AS HomeTeam, a.TeamName AS AwayTeam, v.VenueName
FROM dbo.Matches AS m
JOIN dbo.Teams AS h ON h.TeamID = m.HomeTeamID
JOIN dbo.Teams AS a ON a.TeamID = m.AwayTeamID
JOIN dbo.Venues AS v ON v.VenueID = m.VenueID
WHERE NOT EXISTS (SELECT 1 FROM dbo.Results AS r WHERE r.MatchID = m.MatchID)
ORDER BY m.Kickoff;

-- Report 3. Completed matches and scoring by cup
SELECT t.TournamentName, COUNT(r.MatchID) AS Completed,
       SUM(r.HomeGoals + r.AwayGoals) AS TotalGoals,
       AVG(CAST(r.HomeGoals + r.AwayGoals AS decimal(8,2))) AS AverageGoals
FROM dbo.Tournaments AS t
JOIN dbo.Matches AS m ON m.TournamentID = t.TournamentID
JOIN dbo.Results AS r ON r.MatchID = m.MatchID
GROUP BY t.TournamentID, t.TournamentName
ORDER BY TotalGoals DESC, t.TournamentName;

-- Report 4. Teams entering at least three cups
SELECT t.TeamName, COUNT(*) AS CupsEntered
FROM dbo.Registrations AS r JOIN dbo.Teams AS t ON t.TeamID = r.TeamID
GROUP BY t.TeamID, t.TeamName
HAVING COUNT(*) >= 3
ORDER BY CupsEntered DESC, t.TeamName;

-- Report 5. Venue use and first and last fixture
SELECT v.VenueName, COUNT(m.MatchID) AS Fixtures,
       MIN(m.Kickoff) AS FirstFixture, MAX(m.Kickoff) AS LastFixture
FROM dbo.Venues AS v LEFT JOIN dbo.Matches AS m ON m.VenueID = v.VenueID
GROUP BY v.VenueID, v.VenueName
ORDER BY Fixtures DESC, v.VenueName;

-- Report 6. October fixture calendar
SELECT m.Kickoff, c.TournamentName, h.TeamName AS HomeTeam, a.TeamName AS AwayTeam
FROM dbo.Matches AS m JOIN dbo.Tournaments AS c ON c.TournamentID = m.TournamentID
JOIN dbo.Teams AS h ON h.TeamID = m.HomeTeamID
JOIN dbo.Teams AS a ON a.TeamID = m.AwayTeamID
WHERE m.Kickoff >= '20261001' AND m.Kickoff < '20261101'
ORDER BY m.Kickoff;

-- Report 7. Player roster for Gulshan and Lyari
SELECT t.TeamName, p.ShirtNumber, p.PlayerName, p.Position
FROM dbo.Players AS p JOIN dbo.Teams AS t ON t.TeamID = p.TeamID
WHERE t.District IN ('Gulshan', 'Lyari')
ORDER BY t.TeamName, p.ShirtNumber;

-- Report 8. Venues in the mid-size capacity range
SELECT VenueName, Capacity FROM dbo.Venues
WHERE Capacity BETWEEN 750 AND 1500
ORDER BY Capacity DESC, VenueName;

-- Report 9. Matches with above-average combined goals
SELECT h.TeamName AS HomeTeam, a.TeamName AS AwayTeam, r.HomeGoals, r.AwayGoals
FROM dbo.Results AS r JOIN dbo.Matches AS m ON m.MatchID = r.MatchID
JOIN dbo.Teams AS h ON h.TeamID = m.HomeTeamID
JOIN dbo.Teams AS a ON a.TeamID = m.AwayTeamID
WHERE r.HomeGoals + r.AwayGoals >
      (SELECT AVG(CAST(HomeGoals + AwayGoals AS decimal(8,2))) FROM dbo.Results)
ORDER BY r.HomeGoals + r.AwayGoals DESC, m.Kickoff;

-- Report 10. Districts represented in cups starting with G
SELECT DISTINCT t.District
FROM dbo.Registrations AS r JOIN dbo.Teams AS t ON t.TeamID = r.TeamID
JOIN dbo.Tournaments AS c ON c.TournamentID = r.TournamentID
WHERE c.TournamentName LIKE 'G%'
ORDER BY t.District;

-- Report 11. First-quarter matches ending in a draw
SELECT m.Kickoff, h.TeamName AS HomeTeam, a.TeamName AS AwayTeam, r.HomeGoals, r.AwayGoals
FROM dbo.Results AS r JOIN dbo.Matches AS m ON m.MatchID = r.MatchID
JOIN dbo.Teams AS h ON h.TeamID = m.HomeTeamID
JOIN dbo.Teams AS a ON a.TeamID = m.AwayTeamID
WHERE r.HomeGoals = r.AwayGoals AND m.Kickoff < '20260401' AND m.Kickoff >= '20260101'
ORDER BY m.Kickoff;

-- Report 12. Teams with a win or a draw in the October cup
SELECT t.TeamName, s.Wins, s.Draws, s.Points
FROM dbo.TeamStandings AS s JOIN dbo.Teams AS t ON t.TeamID = s.TeamID
WHERE s.TournamentID = 10 AND (s.Wins > 0 OR s.Draws > 0)
ORDER BY s.Points DESC, t.TeamName;

-- Stored procedure demonstration: all fixtures, then one cup only.
EXEC dbo.GetTeamFixtures @TeamID = 1;
EXEC dbo.GetTeamFixtures @TeamID = 1, @TournamentID = 10;
GO
