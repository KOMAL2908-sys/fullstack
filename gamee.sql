CREATE DATABASE IF NOT EXISTS game_db;
USE game_db;

CREATE TABLE players (
    player_id       INT PRIMARY KEY AUTO_INCREMENT,
    username        VARCHAR(50) NOT NULL UNIQUE,
    email           VARCHAR(100) UNIQUE,
    password_hash   VARCHAR(255) NOT NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login      TIMESTAMP NULL,
    is_active       BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

-- Games / Game Modes (e.g. "Battle Royale", "Deathmatch", "Campaign")
CREATE TABLE games (
    game_id         INT PRIMARY KEY AUTO_INCREMENT,
    game_name       VARCHAR(100) NOT NULL UNIQUE,
    description     TEXT,
    max_players     INT DEFAULT 1,
    is_multiplayer  BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB;

-- Matches / Game Sessions
CREATE TABLE matches (
    match_id        INT PRIMARY KEY AUTO_INCREMENT,
    game_id         INT NOT NULL,
    start_time      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time        TIMESTAMP NULL,
    status          ENUM('waiting', 'in_progress', 'finished', 'cancelled')
                    DEFAULT 'waiting',
    winner_id       INT NULL,                     -- NULL for draws or ongoing
    FOREIGN KEY (game_id) REFERENCES games(game_id),
    FOREIGN KEY (winner_id) REFERENCES players(player_id)
) ENGINE=InnoDB;

-- Players participating in a Match (Many-to-Many)
CREATE TABLE match_players (
    match_id        INT NOT NULL,
    player_id       INT NOT NULL,
    score           INT DEFAULT 0,
    kills           INT DEFAULT 0,
    deaths          INT DEFAULT 0,
    is_winner       BOOLEAN DEFAULT FALSE,
    joined_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (match_id, player_id),
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
) ENGINE=InnoDB;


-- 2. Inventory & Items System


-- Items (weapons, skins, power-ups, etc.)
CREATE TABLE items (
    item_id         INT PRIMARY KEY AUTO_INCREMENT,
    item_name       VARCHAR(100) NOT NULL,
    item_type       ENUM('weapon', 'skin', 'powerup', 'currency', 'other')
                    NOT NULL,
    rarity          ENUM('common', 'rare', 'epic', 'legendary') DEFAULT 'common',
    description     TEXT
) ENGINE=InnoDB;

-- Player Inventory
CREATE TABLE player_inventory (
    inventory_id    INT PRIMARY KEY AUTO_INCREMENT,
    player_id       INT NOT NULL,
    item_id         INT NOT NULL,
    quantity        INT DEFAULT 1,
    acquired_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_player_item (player_id, item_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
) ENGINE=InnoDB;


-- 3. Achievements / Leaderboards


-- Achievements
CREATE TABLE achievements (
    achievement_id  INT PRIMARY KEY AUTO_INCREMENT,
    title           VARCHAR(100) NOT NULL,
    description     TEXT,
    points          INT DEFAULT 0
) ENGINE=InnoDB;

-- Player Achievements
CREATE TABLE player_achievements (
    player_id       INT NOT NULL,
    achievement_id  INT NOT NULL,
    unlocked_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (player_id, achievement_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (achievement_id) REFERENCES achievements(achievement_id)
) ENGINE=InnoDB;


-- 4. Optional: Levels / Experience

CREATE TABLE player_stats (
    player_id       INT PRIMARY KEY,
    level           INT DEFAULT 1,
    experience      INT DEFAULT 0,
    total_wins      INT DEFAULT 0,
    total_matches   INT DEFAULT 0,
    FOREIGN KEY (player_id) REFERENCES players(player_id)
) ENGINE=InnoDB;






SELECT 10 + 5   AS Addition      FROM DUAL;
SELECT 10 - 5   AS Subtraction   FROM DUAL;
SELECT 10 * 5   AS Multiplication FROM DUAL;
SELECT 10 / 4   AS Division      FROM DUAL;
SELECT 10 % 3   AS Modulo        FROM DUAL;
SELECT 10 DIV 3 AS Integer_Div   FROM DUAL;

SELECT 10 = 10      AS Equal            FROM DUAL;
SELECT 10 != 5      AS Not_Equal        FROM DUAL;
SELECT 10 <> 5      AS Not_equal2       FROM DUAL;
SELECT 10 > 5       AS Greater_than     FROM DUAL;
SELECT 10 < 5       AS Less_than        FROM DUAL;
SELECT 10 >= 10     AS Greater_equal    FROM DUAL;
SELECT 10 <= 5      AS Less_equal       FROM DUAL;


SELECT 'Rahul' LIKE 'R%'              AS Like_Start     FROM DUAL;
SELECT 'Rahul' LIKE '%ul'             AS Like_End       FROM DUAL;
SELECT 'Rahul' LIKE '%ahu%'           AS Like_Contains  FROM DUAL;
SELECT 'Rahul' NOT LIKE 'A%'          AS Not_Like       FROM DUAL;

SELECT 'rahul@gmail.com' REGEXP '@'               AS Has_At        FROM DUAL;
SELECT '9876543210' REGEXP '^[6-9][0-9]{9}$'      AS Valid_Phone   FROM DUAL;
SELECT 'yourmail@2024' REGEXP '^(?=.*[A-Z])(?=.*[0-9]).{8,}$' AS Strong_Pass FROM DUAL;


-- IN Operator
SELECT 5 IN (1, 3, 5, 7)           AS In_Operator     FROM DUAL;
SELECT 5 NOT IN (1, 2, 3)          AS Not_In          FROM DUAL;

-- BETWEEN Operator
SELECT 25 BETWEEN 20 AND 30        AS Between_Op      FROM DUAL;
SELECT 25 NOT BETWEEN 30 AND 40    AS Not_Between     FROM DUAL;

-- IS NULL / IS NOT NULL
SELECT NULL IS NULL                AS Is_Null         FROM DUAL;
SELECT 'Hello' IS NOT NULL         AS Is_Not_Null     FROM DUAL;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    marks INT,
    is_present VARCHAR(10),
    city VARCHAR(30)
);

INSERT INTO students VALUES
(1, 'Rahul', 20, 85, 'Yes', 'Delhi'),
(2, 'Priya', 19, 45, 'No', 'Mumbai'),
(3, 'Amit', 21, 72, 'Yes', 'Delhi'),
(4, 'Sneha', 18, 30, 'No', 'Pune'),
(5, 'Karan', 22, 90, 'Yes', 'Mumbai');

-- AND → Both conditions must be true
SELECT * FROM students 
WHERE age > 18 AND marks > 70;

-- OR → Any one condition is enough
SELECT * FROM students 
WHERE city = 'Delhi' OR city = 'Mumbai';

-- NOT → Opposite
SELECT * FROM students 
WHERE NOT is_present = 'Yes';

-- Multiple conditions
SELECT * FROM students 
WHERE marks >= 70 AND is_present = 'Yes' AND city = 'Delhi';