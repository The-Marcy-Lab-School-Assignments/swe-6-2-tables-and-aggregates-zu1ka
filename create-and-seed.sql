-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS movies_db;
CREATE DATABASE movies_db;
\c movies_db


-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE movies (
    movie_id        SERIAL          PRIMARY KEY,
    title           VARCHAR(255)    NOT NULL UNIQUE,
    director        VARCHAR(255)    NOT NULL,
    genre           VARCHAR(100)    NOT NULL,
    year            INT             NOT NULL,
    runtime_minutes INT             NOT NULL,
    rating          NUMERIC(3,1)    DEFAULT 0.0
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================


INSERT INTO movies (title, director, genre, year, runtime_minutes, rating) VALUES
    ('The Godfather',          'Francis Ford Coppola', 'crime',   1972, 175, 9.2),
    ('Inception',              'Christopher Nolan',    'sci-fi',  2010, 148, 8.8),
    ('Parasite',               'Bong Joon-ho',         'thriller',2019, 132, 8.6),
    ('The Dark Knight',        'Christopher Nolan',    'action',  2008, 152, 9.0),
    ('Spirited Away',          'Hayao Miyazaki',        'fantasy', 2001, 125, 8.6),
    ('Pulp Fiction',           'Quentin Tarantino',    'crime',   1994, 154, 8.9),
    ('The Shawshank Redemption','Frank Darabont',      'drama',   1994, 142, 9.3),
    ('Get Out',                'Jordan Peele',         'horror',  2017, 104, 7.7),
    ('Mad Max: Fury Road',     'George Miller',        'action',  2015, 120, 8.1),
    ('Everything Everywhere All at Once', 'Daniel Kwan', 'sci-fi', 2022, 139, 8.0);