-- data.sql
-- Insert data into artists table 

INSERT INTO artists (artist_id, artist_name, genre, debut_year) VALUES 

(1, 'The Rolling Stones', 'Rock', 1962), 

(2, 'Beyonce', 'Pop', 1997); 



-- Insert data into albums table 

INSERT INTO albums (album_id, album_title, release_date) VALUES 

(1, 'Exile on Main St.', '1972-05-12'), 

(2, 'Lemonade', '2016-04-23'); 

 

-- Insert data into album_artists table 

INSERT INTO album_artists (album_id, artist_id) VALUES 

(1, 1), 

(2, 2); 

 

-- Insert data into songs table 

INSERT INTO songs (song_id, song_title, length, release_date) VALUES 

(1, 'Tumbling Dice', 3.45, '1972-05-12'), 

(2, 'Formation', 3.26, '2016-04-23'); 

 

-- Insert data into album_songs table 

INSERT INTO album_songs (album_id, song_id) VALUES 

(1, 1), 

(2, 2); 

 

-- Insert data into song_artists table 

INSERT INTO song_artists (song_id, artist_id) VALUES 

(1, 1), 

(2, 2); 

 

-- Insert data into concerts table 

INSERT INTO concerts (concert_id, concert_title, location, date_of_concert) VALUES 

(1, 'Stones World Tour', 'New York', '2023-07-15'), 

(2, 'Beyonce Live', 'Los Angeles', '2023-09-10'); 

 

-- Insert data into concert_artists table 

INSERT INTO concert_artists (concert_id, artist_id) VALUES 

(1, 1), 

(2, 2); 

 

-- Insert data into concert_songs table 

INSERT INTO concert_songs (concert_id, song_id, order_performance) VALUES 

(1, 1, 1), 

(2, 2, 1); 

 

-- Insert data into tickets table 

INSERT INTO tickets (ticket_id, concert_id, purchase_date, ticket_price, seat_zone, seat_number) VALUES 

(1, 1, '2023-06-01', 150.00, 'A', '101'), 

(2, 2, '2023-08-15', 200.00, 'B', '202'); 

 

-- Insert data into fans table 

INSERT INTO fans (fan_id, fan_name, fan_email, age) VALUES 

(1, 'Alice Johnson', 'alice@example.com', 28), 

(2, 'Bob Smith', 'bob@example.com', 35); 

 

-- Insert data into ticket_fans table 

INSERT INTO ticket_fans (ticket_id, fan_id) VALUES 

(1, 1), 

(2, 2); 

 

-- Insert data into fan_favourite_artists table 

INSERT INTO fan_favourite_artists (fan_id, artist_id) VALUES 

(1, 1), 

(2, 2); 