-- cricket_data.sql
-- INSERT statements extracted from cricket.sql (data population)

-- Insert Tournaments
INSERT INTO Tournament (tournament_id, Name, Year) VALUES
(1, 'ICC Cricket World Cup', 2023),
(2, 'ICC T20 World Cup', 2024),
(3, 'Ashes Series', 2023),
(4, 'Indian Premier League', 2024);

-- Insert Bilateral Series
INSERT INTO Bilateral_series (Series_id, Name) VALUES
(101, 'India vs Australia 2023'),
(102, 'England vs Australia 2023'),
(103, 'India vs Pakistan 2024');

-- Insert Venues
INSERT INTO Venue (Venue_id, Stadium, Country, T20_batting_averages, ODI_batting_averages, Test_batting_averages) VALUES
(1, 'Melbourne Cricket Ground', 'Australia', 32.5, 28.9, 35.2),
(2, 'Eden Gardens', 'India', 29.8, 31.4, 38.1),
(3, 'Lords', 'England', 30.1, 29.3, 36.7);

-- Insert Teams
INSERT INTO Team (Team_Name, Captain, VC) VALUES
('India', 'Rohit Sharma', 'Hardik Pandya'),
('Australia', 'Pat Cummins', 'Steve Smith'),
('England', 'Ben Stokes', 'Jos Buttler'),
('Pakistan', 'Babar Azam', 'Shadab Khan');

-- Insert Players
INSERT INTO Player (ID, Name, Age, DOB, Bowling_style, Batting_style, Nationality, Jersey_no) VALUES
(1, 'Virat Kohli', 34, '1988-11-05', 'Right-arm medium', 'Right-handed', 'India', 18),
(2, 'Pat Cummins', 30, '1993-05-08', 'Right-arm fast', 'Right-handed', 'Australia', 30),
(3, 'Joe Root', 33, '1990-12-30', 'Right-arm offbreak', 'Right-handed', 'England', 66),
(4, 'Babar Azam', 29, '1994-10-15', 'Right-arm offbreak', 'Right-handed', 'Pakistan', 56);

-- Insert Matches
INSERT INTO `Match` (Match_id, Umpire, Result, Score1, Score2, Format, Date) VALUES
(1001, 'Richard Illingworth', 'Australia won', 320, 285, 'ODI', '2023-11-19'),
(1002, 'Nitin Menon', 'India won', 210, 208, 'T20', '2024-05-12'),
(1003, 'Chris Gaffaney', 'England won', 285, 280, 'Test', '2023-07-01');

-- Link Matches to Tournaments
INSERT INTO consists_of (tournament_id, Match_id) VALUES
(1, 1001),
(2, 1002),
(3, 1003);

-- Link Matches to Series
INSERT INTO includes (Series_id, Match_id) VALUES
(101, 1001),
(103, 1002),
(102, 1003);

-- Link Matches to Venues
INSERT INTO played_at (Match_id, Venue_id) VALUES
(1001, 1),
(1002, 2),
(1003, 3);

-- Assign Teams to Tournaments
INSERT INTO competes_in (Team_Name, tournament_id) VALUES
('India', 1),
('Australia', 1),
('India', 2),
('Pakistan', 2),
('England', 3),
('Australia', 3);

-- Assign Players to Teams
INSERT INTO plays_for (ID, Team_Name) VALUES
(1, 'India'),
(2, 'Australia'),
(3, 'England'),
(4, 'Pakistan');

-- Record Player Match Participation
INSERT INTO plays_in_match (ID, Match_id) VALUES
(1, 1001),
(2, 1001),
(1, 1002),
(4, 1002),
(3, 1003),
(2, 1003);

-- Insert Match Statistics
INSERT INTO Player_match_stats (player_id, Match_id, Balls_faced, Runs, Overs_bowled, Runs_given, Wickets, Catches, Stumpouts, Runouts) VALUES
(1, 1001, 120, 85, 0, 0, 0, 2, 0, 1),
(2, 1001, 60, 45, 10.0, 48, 2, 1, 0, 0),
(1, 1002, 55, 78, 0, 0, 0, 1, 0, 0),
(4, 1002, 48, 62, 4.0, 32, 1, 0, 0, 1);

-- Insert Batting Statistics
INSERT INTO Batting_stats (Batting_id, Format, Runs, Average, Strike_rate, Matches, Fifties, Hundreds, Highest_score) VALUES
(101, 'ODI', 12877, 57.8, 93.2, 268, 65, 46, 183),
(102, 'Test', 8547, 49.4, 55.6, 111, 29, 28, 254),
(103, 'T20', 4008, 52.7, 137.9, 115, 37, 1, 122);

-- Link Players to Batting Stats
INSERT INTO has_batting_stats (ID, Batting_id) VALUES
(1, 101),
(1, 103),
(3, 102);

-- Insert Bowling Statistics
INSERT INTO Bowling_stats (Bowling_id, Format, Matches, Wickets, Economy_rate, Best_figures) VALUES
(201, 'ODI', 142, 217, 4.7, '5/28'),
(202, 'Test', 96, 239, 2.8, '6/23'),
(203, 'T20', 78, 97, 7.1, '4/16');

-- Link Players to Bowling Stats
INSERT INTO has_bowling_stats (ID, Bowling_id) VALUES
(2, 201),
(2, 202),
(4, 203);

-- Insert Fielding Statistics
INSERT INTO Fielding_stats (Fielding_id, Format, Matches, Catches, Stumpings, Runouts) VALUES
(301, 'ODI', 268, 143, 0, 23),
(302, 'Test', 111, 89, 0, 12),
(303, 'T20', 115, 67, 0, 15);

-- Link Players to Fielding Stats
INSERT INTO has_fielding_stats (ID, Fielding_id) VALUES
(1, 301),
(3, 302),
(4, 303);

-- Insert Tournament-Specific Stats
INSERT INTO has_batting_stats_tournament (player_id, tournament_id, Batting_id) VALUES
(1, 1, 101),
(1, 2, 103);

INSERT INTO has_bowling_stats_tournament (player_id, tournament_id, Bowling_id) VALUES
(2, 1, 201),
(2, 3, 202);
