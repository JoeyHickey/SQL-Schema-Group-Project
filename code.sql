-- Task 3, View
CREATE VIEW fan_concert_summary AS
SELECT f.fan_name, c.concert_title, COUNT(t.ticket_id) AS tickets_purchased
FROM fans f
JOIN ticket_fans tf ON f.fan_id = tf.fan_id
JOIN tickets t ON tf.ticket_id = t.ticket_id
JOIN concerts c ON t.concert_id = c.concert_id
GROUP BY f.fan_name, c.concert_title
HAVING COUNT(t.ticket_id) > 0;


-- Task 4, BEFORE and AFTER triggers
--BEFORE trigger
DELIMITER $$

CREATE TRIGGER before_fans_insert
BEFORE INSERT ON fans
FOR EACH ROW
BEGIN
    IF NEW.age < 15 OR NEW.age > 120 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Age must be between 15 and 120.';
    END IF;
END;
$$

DELIMITER ;

--AFTER trigger
DELIMITER $$

CREATE TRIGGER after_song_artist_insert
AFTER INSERT ON song_artists
FOR EACH ROW
BEGIN
    -- Once a new song with an artist gets released, the artist's last activity is updated.
    UPDATE artists
    SET last_activity_date = CURDATE()
    WHERE artist_id = NEW.artist_id;
END;
$$

DELIMITER ;


--Task 5, function
DELIMITER $$
CREATE FUNCTION total_occupied_seats(concerts_id_input INTEGER)
RETURNS INTEGER
DETERMINISTIC
BEGIN
      DECLARE total_seats INTEGER;
      SELECT COUNT(DISTINCT seat_number)
      INTO total_seats
      FROM tickets
      WHERE concert_id = concert_id_input
      RETURN total_seats;
END$$
DELIMITER ;

--Task 6, procedure
DELIMITER $$
CREATE PROCEDURE check_and_insert_song(
                IN song_id_input INTEGER,
                IN album_id_input INTEGER
)
BEGIN
        DECLARE song_release_date DATE;
        DECLARE album_release_date DATE;
        DECLARE count_existing_association INTEGER;

SELECT COUNT(*)
INTO count_existing_association
FROM album_songs
WHERE song_id = song_id_input AND album_id = album_id_input

IF count_existing_association = 0 THEN
    INSERT INTO album_songs (album_id, song_id) VALUES (album_id_input, song_id_input);
    SELECT release_date INTO song_release_date FROM songs WHERE song_id = song_id_input;
    SELECT release_date INTO album_release_date FROM albums WHERE album_id = album_id_input;

IF song_release_date > album_release_date THEN
           UPDATE songs
           SET release_date = album_release_date
           WHERE song_id = song_id_input;
        END IF;
    END IF;
END $$

DELIMITER ;
