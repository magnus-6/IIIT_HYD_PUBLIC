========================================================
CS6.302 - Software System Development
Lab 2 :: SQL Stored Procedures & Cursors
Submission: README.TXT
========================================================

Student Name   : Surjit mandal
Roll Number    : 2025201057
Course Code    : CS6.302
Lab Activity   : Lab - 2
--------------------------------------------------------
1. FILES INCLUDED IN THIS ZIP
--------------------------------------------------------
q1.sql   -> Procedure ShowAllSubscribers()
q2.sql   -> Procedure FetchSubscriberHistory(IN p_sub INT)
q3.sql   -> Procedure InsertSubscriberIfMissing(IN p_name VARCHAR(100))
q4.sql   -> Procedure GenerateWatchReport()
q5.sql   -> Procedure LoopSubscribersHistory()
README.TXT -> This file with execution steps & repository link

--------------------------------------------------------
2. PREREQUISITES
--------------------------------------------------------
- MySQL Workbench 8.0 or later
- MySQL user with privileges to CREATE DATABASE, CREATE PROCEDURE, and INSERT data

--------------------------------------------------------
3. EXECUTION STEPS
--------------------------------------------------------
Step 1: Launch MySQL Workbench and connect to your MySQL server.

Step 2: Create and select the working database:
    CREATE DATABASE IF NOT EXISTS lab2_mod;
    USE lab2_mod;

Step 3: Create tables:
    CREATE TABLE ShowsMod (
        ID_Show INT PRIMARY KEY,
        ShowTitle VARCHAR(100),
        ShowGenre VARCHAR(50),
        YearReleased INT
    );

    CREATE TABLE SubscribersMod (
        ID_Sub INT PRIMARY KEY AUTO_INCREMENT,
        Name_Sub VARCHAR(100),
        Date_Sub DATE
    );

    CREATE TABLE WatchHistoryMod (
        ID_History INT PRIMARY KEY,
        ID_Show INT,
        ID_Sub INT,
        MinutesWatched INT,
        FOREIGN KEY (ID_Show) REFERENCES ShowsMod(ID_Show),
        FOREIGN KEY (ID_Sub) REFERENCES SubscribersMod(ID_Sub)
    );

Step 4: Insert sample data:
    INSERT INTO ShowsMod (ID_Show, ShowTitle, ShowGenre, YearReleased) VALUES
    (1, 'Stranger Things', 'Sci-Fi', 2016),
    (2, 'The Crown', 'Drama', 2016),
    (3, 'The Witcher', 'Fantasy', 2019);

    INSERT INTO SubscribersMod (ID_Sub, Name_Sub, Date_Sub) VALUES
    (1, 'Emily Clark', '2023-01-10'),
    (2, 'Chris Adams', '2023-02-15'),
    (3, 'Jordan Smith', '2023-03-05');

    INSERT INTO WatchHistoryMod (ID_History, ID_Sub, ID_Show, MinutesWatched) VALUES
    (1, 1, 1, 100),
    (2, 1, 2, 10),
    (3, 2, 1, 20),
    (4, 2, 2, 40),
    (5, 2, 3, 10),
    (6, 3, 2, 10),
    (7, 3, 1, 10);

Step 5: Execute each stored procedure file in order:
    SOURCE q1.sql;
    SOURCE q2.sql;
    SOURCE q3.sql;
    SOURCE q4.sql;
    SOURCE q5.sql;

Step 6: Test with the following example calls:
    CALL ShowAllSubscribers();
    CALL FetchSubscriberHistory(1);
    CALL InsertSubscriberIfMissing('Michael Scott');
    CALL InsertSubscriberIfMissing('Emily Clark');
    CALL GenerateWatchReport();
    CALL LoopSubscribersHistory();

--------------------------------------------------------
4. GIT REPOSITORY LINK
--------------------------------------------------------
<https://github.com/magnus-6/IIIT_HYD_PUBLIC/tree/f9ce05797d2c0116749bfca450436b80133e50ab/SSD/assignment%201>

========================================================

