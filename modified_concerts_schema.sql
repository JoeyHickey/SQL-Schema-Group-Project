--Task 1
CREATE TABLE artists (
  artist_id INTEGER PRIMARY KEY,
  artist_name VARCHAR(128),
  genre VARCHAR(64),
  debut_year YEAR,
  last_activity_date DATE -- Added for AFTER trigger to track the artist's latest activity
);

CREATE TABLE albums (
  album_id INTEGER PRIMARY KEY,
  album_title VARCHAR(256),
  release_date DATE
);

CREATE TABLE album_artists (
  album_id INTEGER,
  artist_id INTEGER,
  PRIMARY KEY (album_id, artist_id),
  FOREIGN KEY (album_id) REFERENCES albums(album_id) ON DELETE CASCADE,
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE
);

CREATE TABLE songs (
  song_id INTEGER PRIMARY KEY,
  song_title VARCHAR(128),
  length REAL,
  release_date DATE
);

CREATE TABLE album_songs ( 
  album_id INTEGER, 
  song_id INTEGER, 
  PRIMARY KEY (album_id, song_id), 
  FOREIGN KEY (album_id) REFERENCES albums(album_id) ON DELETE CASCADE, 
  FOREIGN KEY (song_id) REFERENCES songs(song_id) ON DELETE CASCADE 
); 

CREATE TABLE song_artists ( 
  song_id INTEGER, 
  artist_id INTEGER, 
  PRIMARY KEY (song_id, artist_id), 
  FOREIGN KEY (song_id) REFERENCES songs(song_id) ON DELETE CASCADE, 
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE 
); 

CREATE TABLE concerts (
  concert_id INTEGER PRIMARY KEY,
  concert_title VARCHAR(256),
  location VARCHAR(256),
  date_of_concert DATE
);

CREATE TABLE concert_artists ( 
  concert_id INTEGER, 
  artist_id INTEGER, 
  PRIMARY KEY (concert_id, artist_id), 
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id) ON DELETE CASCADE, 
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE 
); 
 
CREATE TABLE concert_songs (
  concert_id INTEGER,
  song_id INTEGER,
  order_performance TINYINT,
  PRIMARY KEY (concert_id, song_id), 
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id) ON DELETE CASCADE, 
  FOREIGN KEY (song_id) REFERENCES songs(song_id) ON DELETE CASCADE
);

CREATE TABLE tickets (
  ticket_id INTEGER PRIMARY KEY,
  concert_id INTEGER,
  purchase_date DATE,
  ticket_price DOUBLE,
  seat_zone  VARCHAR(16),
  seat_number VARCHAR(16),
  FOREIGN KEY (concert_id) REFERENCES concerts(concert_id) ON DELETE CASCADE
);

CREATE TABLE fans (
  fan_id INTEGER(10),
  fan_name VARCHAR(128),
  fan_email VARCHAR(128),
  age TINYINT,
);

CREATE TABLE ticket_fans ( 
  ticket_id INTEGER, 
  fan_id INTEGER, 
  PRIMARY KEY (ticket_id, fan_id), 
  FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id) ON DELETE CASCADE, 
  FOREIGN KEY (fan_id) REFERENCES fans(fan_id) ON DELETE CASCADE 
); 

 
CREATE TABLE fan_favourite_artists ( 
  fan_id INTEGER, 
  artist_id INTEGER, 
  PRIMARY KEY (fan_id, artist_id), 
  FOREIGN KEY (fan_id) REFERENCES fans(fan_id) ON DELETE CASCADE, 
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE 
);