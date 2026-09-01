create database game;

use game;
CREATE TABLE Players 
(
    player_id INT PRIMARY KEY ,
    username VARCHAR(50) ,
    email VARCHAR(100),
    join_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Runs 
(
    run_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT ,
    score INT ,
    distance INT ,
    coins INT ,
    run_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

CREATE TABLE Items 
(
    item_id INT PRIMARY KEY ,
    item_name VARCHAR(50) ,
    item_type varchar(20),
    price INT
);

CREATE TABLE Player_Items 
(
    player_id INT,
    item_id INT,
    acquired_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (player_id, item_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (item_id) REFERENCES Items(item_id)
);

CREATE TABLE Missions 
(
    mission_id INT PRIMARY KEY ,
    description VARCHAR(255) ,
    reward_coins INT
);

CREATE TABLE Player_Missions 
(
    player_id INT,
    mission_id INT,
    progress INT DEFAULT 0,
    completed BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (player_id, mission_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (mission_id) REFERENCES Missions(mission_id)
);
INSERT INTO Players (username, email,player_id)VALUES ('SpeedRunner', 'speedrunner@example.com',122);
INSERT INTO Players (username, email,player_id)VALUES ('CoinHunter', 'coinhunter@example.com',123);
INSERT INTO Players (username, email,player_id)VALUES ('HoverKing', 'hoverking@example.com',124);
