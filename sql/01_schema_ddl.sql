-- DDL: Base and schedule tables

CREATE TABLE festivals (
    festival_id INT PRIMARY KEY,
    festival_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    max_capacity INT CHECK (max_capacity > 0),
    status VARCHAR(20) DEFAULT 'Scheduled',
    CHECK (end_date >= start_date)
);

CREATE TABLE stages (
    stage_id INT PRIMARY KEY,
    festival_id INT NOT NULL,
    stage_name VARCHAR(50) NOT NULL,
    capacity INT CHECK (capacity > 0),
    stage_type VARCHAR(30) DEFAULT 'open-air',
    FOREIGN KEY (festival_id) REFERENCES festivals(festival_id)
);

CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    country VARCHAR(50) DEFAULT 'Turkey',
    contact_email VARCHAR(100) UNIQUE
);

CREATE TABLE performances (
    performance_id INT PRIMARY KEY,
    festival_id INT NOT NULL,
    stage_id INT NOT NULL,
    artist_id INT NOT NULL,
    performance_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    performance_fee DECIMAL(10, 2) CHECK (performance_fee >= 0),
    is_headliner BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (festival_id) REFERENCES festivals(festival_id),
    FOREIGN KEY (stage_id) REFERENCES stages(stage_id),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE attendees (
    attendee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    birth_date DATE NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY,
    festival_id INT NOT NULL,
    attendee_id INT NOT NULL,
    ticket_type VARCHAR(20) NOT NULL CHECK (ticket_type IN ('VIP', 'REGULAR', 'STUDENT', 'EARLY BIRD')),
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    purchase_date DATE DEFAULT CURRENT_DATE,
    payment_status VARCHAR(20) DEFAULT 'paid',
    FOREIGN KEY (festival_id) REFERENCES festivals(festival_id),
    FOREIGN KEY (attendee_id) REFERENCES attendees(attendee_id)
);

CREATE TABLE sponsors (
    sponsor_id INT PRIMARY KEY,
    festival_id INT NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(50) NOT NULL,
    sponsorship_tier VARCHAR(20) DEFAULT 'Gold' CHECK (sponsorship_tier IN ('Platinum', 'Gold', 'Silver', 'Bronze')),
    sponsorship_amount DECIMAL(12, 2) NOT NULL CHECK (sponsorship_amount > 0),
    FOREIGN KEY (festival_id) REFERENCES festivals(festival_id)
);
