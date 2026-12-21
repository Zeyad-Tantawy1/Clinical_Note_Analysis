-- Database schema for Clinical Note Analysis
-- Rebuilt from the queries in app/models and app/views.
-- Import with:  mysql -u root -p < schema.sql

CREATE DATABASE IF NOT EXISTS project CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE project;

CREATE TABLE IF NOT EXISTS users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    email       VARCHAR(100) NOT NULL UNIQUE,
    pass        VARCHAR(255) NOT NULL,              -- password_hash() output
    role        VARCHAR(20)  NOT NULL DEFAULT 'USER', -- 'USER' or 'ADMIN'
    description TEXT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS topics (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    user        VARCHAR(50)  NOT NULL,              -- username of the author
    date        DATETIME     NOT NULL,
    replies     INT          NOT NULL DEFAULT 0,
    status      VARCHAR(20)  NOT NULL DEFAULT 'open'
);

CREATE TABLE IF NOT EXISTS comments (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    topic_id  INT          NOT NULL,
    content   TEXT         NOT NULL,
    user      VARCHAR(50)  NOT NULL,
    date      DATETIME     NOT NULL,
    FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE
);
