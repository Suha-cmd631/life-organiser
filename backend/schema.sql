CREATE TABLE User(
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL
);
CREATE TABLE EnergyLevels(
    level_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    energy_percentage INT CHECK (energy_percentage BETWEEN 0 AND 100),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Personality(
    personality_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    personality_type TEXT CHECK(personality_type IN ('Introvert', 'Extrovert', 'Ambivert')),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Workstyle(
    workstyle_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    preferred_time TEXT CHECK(preferred_time IN ('Early Bird', 'Night Owl', 'Flexible')),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Mood(
    mood_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    current_mood TEXT CHECK(current_mood IN ('Energetic', 'Calm', 'Tired', 'Stressed', 'Focused', 'Happy')),
    mood_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Activity(
    activity_id INT PRIMARY KEY AUTO_INCREMENT,
    activity_name TEXT UNIQUE
);
CREATE TABLE UserActivity(  -- //many to many
    user_id INT,
    activity_id INT,
    PRIMARY KEY (user_id, activity_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (activity_id) REFERENCES Activity(activity_id)
);
CREATE TABLE OngoingStatus(
    user_id INT PRIMARY KEY,
    current_step INT,
    completed BOOLEAN DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Reward(
    reward_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    points INT DEFAULT 0,
    streak INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);