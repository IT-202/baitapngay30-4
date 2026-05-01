

USE ss4;

CREATE TABLE IF NOT EXISTS movies (
    id               INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(255)   NOT NULL,
    duration_minutes INT            NOT NULL CHECK (duration_minutes > 0),
    age_restriction  INT            NOT NULL DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE IF NOT EXISTS rooms (
    id         INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    max_seats  INT          NOT NULL CHECK (max_seats > 0),
    status     ENUM('active', 'maintenance') NOT NULL DEFAULT 'active'
);


CREATE TABLE IF NOT EXISTS showtimes (
    id           INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    movie_id     INT            NOT NULL,
    room_id      INT            NOT NULL,
    show_time    DATETIME       NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0),

	FOREIGN KEY (movie_id)  REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id)   REFERENCES rooms(id)  ON DELETE RESTRICT

);


CREATE TABLE IF NOT EXISTS bookings (
    id            INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
    showtime_id   INT          NOT NULL,
    customer_name VARCHAR(150) NOT NULL,
    phone         VARCHAR(20)  NOT NULL,
    booking_date  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
);
show tables ;