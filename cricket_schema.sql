-- cricket_schema.sql
-- Schema (CREATE TABLE statements) extracted from cricket.sql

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
