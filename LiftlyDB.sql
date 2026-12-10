DROP DATABASE IF EXISTS LiftlyDB;
CREATE DATABASE IF NOT EXISTS LiftlyDB;
USE LiftlyDB;

# CREATE TABLES

CREATE TABLE IF NOT EXISTS Users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Workouts (
    workout_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    workout_name VARCHAR(100) NOT NULL,
    created_at DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE IF NOT EXISTS Exercises (
    exercise_id INTEGER PRIMARY KEY,
    exercise_name VARCHAR(50) NOT NULL UNIQUE,
    muscle_group VARCHAR(50) NOT NULL
);

# Junction table
CREATE TABLE IF NOT EXISTS WorkoutExercises (
    workout_id INTEGER NOT NULL,
    exercise_id INTEGER NOT NULL,
    sets INTEGER NOT NULL,
    reps INTEGER NOT NULL,
    PRIMARY KEY (workout_id, exercise_id),
    FOREIGN KEY (workout_id) REFERENCES Workouts(workout_id),
    FOREIGN KEY (exercise_id) REFERENCES Exercises(exercise_id)
);

CREATE TABLE IF NOT EXISTS WorkoutSessions (
    session_id INTEGER PRIMARY KEY,
    workout_id INTEGER NOT NULL,
    completed_date DATE NOT NULL,
    duration_minutes INTEGER NOT NULL,
    notes TEXT,
    FOREIGN KEY (workout_id) REFERENCES Workouts(workout_id)
);


# SEED: SAMPLE DATA

# Users info
INSERT INTO Users
(user_id, username, first_name, last_name, email, password)
VALUES
(1, 'Monce1', 'Monce', 'Mar', 'monce@example.com', 'passw123'),
(2, 'Tenzin2', 'Tenzin', 'Cho', 'tenzin@example.com', 'passw234'),
(3, 'Madona3', 'Madona', 'Wam', 'madona@example.com', 'passw345'),
(4, 'Celenia4', 'Celenia', 'Tir', 'celenia@example.com', 'passw456');


# Exercises info
INSERT INTO Exercises
(exercise_id, exercise_name, muscle_group)
VALUES
(1, 'Hip Thrust', 'Glutes'),
(2, 'Squats', 'Legs'),
(3, 'Chest Press', 'Chest'),
(4, 'Pull-ups', 'Back'),
(5, 'Lateral Raises', 'Shoulders'),
(6, 'Bicep Curl', 'Biceps');


# Workouts info
INSERT INTO Workouts
(workout_id, user_id, workout_name, created_at)
VALUES
(1, 1, 'Glute Day', '2026-11-25'),
(2, 1, 'Leg Day', '2026-11-26'),
(3, 2, 'Upper Body', '2026-11-28'),
(4, 3, 'Arm Day', '2026-12-02'),
(5, 2, 'Back Day', '2026-12-04');


# Workout Exercises
INSERT INTO WorkoutExercises
(workout_id, exercise_id, sets, reps)
VALUES
(1, 1, 4, 12),
(1, 2, 3, 10),
(2, 2, 4, 8),
(3, 3, 3, 12),
(3, 4, 3, 6),
(3, 5, 4, 15),
(4, 6, 4, 10),
(5, 4, 3, 8);


# Completed Workouts
INSERT INTO WorkoutSessions
(session_id, workout_id, completed_date, duration_minutes)
VALUES
(1, 1, '2026-12-01', 45),
(2, 3, '2026-12-02', 35),
(3, 1, '2026-12-03', 50),
(4, 2, '2026-12-05', 25),
(5, 4, '2026-12-05', 30),
(6, 1, '2026-12-07', 40),
(7, 3, '2026-12-08', 38);


# QUERIES

# Query 1: Show exercises in each workout
SELECT Workouts.workout_name, Exercises.exercise_name,
WorkoutExercises.sets, WorkoutExercises.reps
FROM Workouts
INNER JOIN WorkoutExercises
ON Workouts.workout_id = WorkoutExercises.workout_id
INNER JOIN Exercises
ON WorkoutExercises.exercise_id = Exercises.exercise_id
ORDER BY Workouts.workout_name ASC;


# Query 2: Count completed workout sessions for each user
SELECT Users.username,
COUNT(WorkoutSessions.session_id) AS total_sessions
FROM Users
JOIN Workouts
ON Users.user_id = Workouts.user_id
JOIN WorkoutSessions
ON Workouts.workout_id = WorkoutSessions.workout_id
GROUP BY Users.username
ORDER BY total_sessions DESC;


# Query 3: Show the five most recent completed workouts
SELECT Users.username, Workouts.workout_name,
WorkoutSessions.completed_date, WorkoutSessions.duration_minutes
FROM Users
INNER JOIN Workouts
ON Users.user_id = Workouts.user_id
INNER JOIN WorkoutSessions
ON Workouts.workout_id = WorkoutSessions.workout_id
ORDER BY WorkoutSessions.completed_date DESC
LIMIT 5;
