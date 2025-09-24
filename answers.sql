-- a Database Management System for a Football club that manages young talents and nature their talents
-- Give them Opportunities to be scouted by big clubs nation wide
-- Also tracks their academic progress in different schools


-- create the database
CREATE DATABASE football_academy;
USE football_academy;

-- players table
CREATE TABLE Players (
    player_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    category VARCHAR(20) NOT NULL, -- U12, U16, U20
    position VARCHAR(30),          -- Striker, Midfielder, Goalkeeper
    guardian_name VARCHAR(100),
    guardian_contact VARCHAR(50)
);

-- academics table (each player should have at most one academic record)
CREATE TABLE Academics (
    academic_id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL UNIQUE, -- one-to-one relationship
    school_name VARCHAR(100) NOT NULL,
    average_grade VARCHAR(5),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- coaches table
CREATE TABLE Coaches (
    coach_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL
);

-- training sessions table
CREATE TABLE TrainingSessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    session_date DATE NOT NULL,
    focus_area VARCHAR(100) NOT NULL,
    coach_id INT NOT NULL,
    FOREIGN KEY (coach_id) REFERENCES Coaches(coach_id)
);

-- training attendance (many-to-many between players and sessions)
CREATE TABLE TrainingAttendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    player_id INT NOT NULL,
    attendance_status VARCHAR(20) NOT NULL, -- Present / Absent
    performance_score INT CHECK (performance_score BETWEEN 1 AND 10),
    FOREIGN KEY (session_id) REFERENCES TrainingSessions(session_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- matches table
CREATE TABLE Matches (
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    match_date DATE NOT NULL,
    opponent VARCHAR(100) NOT NULL,
    result VARCHAR(20) NOT NULL
);

-- match performance per player
CREATE TABLE MatchPerformance (
    performance_id INT AUTO_INCREMENT PRIMARY KEY,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    goals INT DEFAULT 0,
    assists INT DEFAULT 0,
    minutes_played INT,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- external clubs table
CREATE TABLE Clubs (
    club_id INT AUTO_INCREMENT PRIMARY KEY,
    club_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    contact_email VARCHAR(100) UNIQUE
);

-- transfers table (linking players to clubs)
CREATE TABLE Transfers (
    transfer_id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    club_id INT NOT NULL,
    transfer_date DATE NOT NULL,
    transfer_fee DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (club_id) REFERENCES Clubs(club_id)
);

-- SAMPLE DATA

-- players
INSERT INTO Players (first_name, last_name, date_of_birth, category, position, guardian_name, guardian_contact)
VALUES 
('Kevin', 'Otieno', '2010-05-14', 'U16', 'Striker', 'James Otieno', '0712345678'),
('Brian', 'Mwangi', '2008-03-22', 'U20', 'Midfielder', 'Mary Mwangi', '0722123456');

-- academics
INSERT INTO Academics (player_id, school_name, average_grade)
VALUES 
(1, 'Nairobi High School', 'B'),
(2, 'Kasarani Secondary', 'C+');

-- coaches
INSERT INTO Coaches (first_name, last_name, specialization, email)
VALUES 
('David', 'Kamau', 'Fitness', 'david.kamau@academy.com');

-- training session
INSERT INTO TrainingSessions (session_date, focus_area, coach_id)
VALUES 
('2025-09-15', 'Passing Drills', 1);

-- training attendance
INSERT INTO TrainingAttendance (session_id, player_id, attendance_status, performance_score)
VALUES 
(1, 1, 'Present', 8),
(1, 2, 'Present', 7);

-- match
INSERT INTO Matches (match_date, opponent, result)
VALUES 
('2025-09-20', 'Kibera Academy', 'Win');

-- match performance
INSERT INTO MatchPerformance (match_id, player_id, goals, assists, minutes_played)
VALUES 
(1, 1, 2, 1, 90),
(1, 2, 0, 2, 85);

-- clubs
INSERT INTO Clubs (club_name, country, contact_email)
VALUES 
('SOUTH B UNITED', 'Kenya', 'southside123@gmail.com');

-- transfer
INSERT INTO Transfers (player_id, club_id, transfer_date, transfer_fee)
VALUES 
(1, 1, '2025-09-25', 1000000.00);
