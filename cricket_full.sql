-- Tournament
CREATE TABLE Tournament (
    tournament_id INT PRIMARY KEY,
    Name VARCHAR(100),
    Year INT
);

-- Series
CREATE TABLE Bilateral_series (
    Series_id INT PRIMARY KEY,
    Name VARCHAR(100)
);

-- Match
CREATE TABLE `Match` (
    Match_id INT PRIMARY KEY,
    Umpire VARCHAR(100),
    Result VARCHAR(100),
    Score1 INT,
  	Score2 INT,
    Format VARCHAR(20),
    Date DATE
);

-- Series-Match relationship
CREATE TABLE includes (
    Series_id INT,
    Match_id INT,
    FOREIGN KEY (Series_id) REFERENCES Bilateral_series(Series_id),
    FOREIGN KEY (Match_id) REFERENCES `Match`(Match_id)
);

-- Tournament-Match relationship
CREATE TABLE consists_of (
    tournament_id INT,
    Match_id INT,
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id),
    FOREIGN KEY (Match_id) REFERENCES `Match`(Match_id)
);

-- Venue
CREATE TABLE Venue (
    Venue_id INT PRIMARY KEY,
    Stadium VARCHAR(100),
    Country VARCHAR(50),
    T20_batting_averages FLOAT,
    ODI_batting_averages FLOAT,
    Test_batting_averages FLOAT
);

-- Match-Venue relationship
CREATE TABLE played_at (
    Match_id INT,
    Venue_id INT,
    FOREIGN KEY (Match_id) REFERENCES `Match`(Match_id),
    FOREIGN KEY (Venue_id) REFERENCES Venue(Venue_id)
);

-- Team
CREATE TABLE Team (
    Team_Name VARCHAR(50) PRIMARY KEY,
    Captain VARCHAR(50),
    VC VARCHAR(50)
);

-- Player
CREATE TABLE Player (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    DOB DATE,
    Bowling_style VARCHAR(50),
    Batting_style VARCHAR(50),
    Nationality VARCHAR(50),
    Jersey_no INT
);

-- Team-Tournament relationship
CREATE TABLE competes_in (
    Team_Name VARCHAR(50),
    tournament_id INT,
    FOREIGN KEY (Team_Name) REFERENCES Team(Team_Name),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id)
);

-- Player-Team relationship
CREATE TABLE plays_for (
    ID INT,
    Team_Name VARCHAR(50),
    FOREIGN KEY (ID) REFERENCES Player(ID),
    FOREIGN KEY (Team_Name) REFERENCES Team(Team_Name)
);

-- Match-Player relationship
CREATE TABLE plays_in_match (
    ID INT,
    Match_id INT,
    FOREIGN KEY (ID) REFERENCES Player(ID),
    FOREIGN KEY (Match_id) REFERENCES `Match`(Match_id)
);

-- Match stats
CREATE TABLE Player_match_stats (
    player_id INT,
    Match_id INT,
    Balls_faced INT,
    Runs INT,
    Overs_bowled FLOAT,
    Runs_given INT,
    Wickets INT,
    Catches INT,
    Stumpouts INT,
    Runouts INT,
    PRIMARY KEY (player_id, Match_id),
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (Match_id) REFERENCES `Match`(Match_id)
);

-- Player-Tournament relationship
CREATE TABLE plays_in_tournament (
    ID INT,
    player_id INT,
    tournament_id INT,
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id)
);

-- Player_Tournament_Stats
CREATE TABLE Player_tournament_stats (
    player_id INT,
    tournament_id INT,
    PRIMARY KEY (player_id, tournament_id),
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id)
);

-- Batting Stats
CREATE TABLE Batting_stats (
    Batting_id INT PRIMARY KEY,
    Format VARCHAR(20),
    Runs INT,
    Average FLOAT,
    Strike_rate FLOAT,
    Matches INT,
    Fifties INT,
    Hundreds INT,
    Highest_score INT
);

-- has_batting_stats
CREATE TABLE has_batting_stats (
    ID INT,
    Batting_id INT,
    FOREIGN KEY (ID) REFERENCES Player(ID),
    FOREIGN KEY (Batting_id) REFERENCES Batting_stats(Batting_id)
);

-- Bowling Stats
CREATE TABLE Bowling_stats (
    Bowling_id INT PRIMARY KEY,
    Format VARCHAR(20),
    Matches INT,
    Wickets INT,
    Economy_rate FLOAT,
    Best_figures VARCHAR(20)
);

-- has_bowling_stats
CREATE TABLE has_bowling_stats (
    ID INT,
    Bowling_id INT,
    FOREIGN KEY (ID) REFERENCES Player(ID),
    FOREIGN KEY (Bowling_id) REFERENCES Bowling_stats(Bowling_id)
);

-- Fielding Stats
CREATE TABLE Fielding_stats (
    Fielding_id INT PRIMARY KEY,
    Format VARCHAR(20),
    Matches INT,
    Catches INT,
    Stumpings INT,
    Runouts INT
);

-- has_fielding_stats
CREATE TABLE has_fielding_stats (
    ID INT,
    Fielding_id INT,
    FOREIGN KEY (ID) REFERENCES Player(ID),
    FOREIGN KEY (Fielding_id) REFERENCES Fielding_stats(Fielding_id)
);

-- Tournament-specific stats (batting)
CREATE TABLE has_batting_stats_tournament (
    player_id INT,
    tournament_id INT,
    Batting_id INT,
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id),
    FOREIGN KEY (Batting_id) REFERENCES Batting_stats(Batting_id)
);

-- Tournament-specific stats (bowling)
CREATE TABLE has_bowling_stats_tournament (
    player_id INT,
    tournament_id INT,
    Bowling_id INT,
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id),
    FOREIGN KEY (Bowling_id) REFERENCES Bowling_stats(Bowling_id)
);

-- Tournament-specific stats (fielding)
CREATE TABLE has_fielding_stats_tournament (
    player_id INT,
    tournament_id INT,
    Fielding_id INT,
    FOREIGN KEY (player_id) REFERENCES Player(ID),
    FOREIGN KEY (tournament_id) REFERENCES Tournament(tournament_id),
    FOREIGN KEY (Fielding_id) REFERENCES Fielding_stats(Fielding_id)
);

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

-- Queries

