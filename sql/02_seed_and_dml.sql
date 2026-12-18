-- DML: Insert sample records

INSERT INTO festivals (festival_id, festival_name, city, start_date, end_date, max_capacity, status)
VALUES
    (1, 'Bosphorus Rock Fest', 'Istanbul', '2026-07-10', '2026-07-12', 25000, 'Scheduled'),
    (2, 'Mediterranean Jazz Nights', 'Antalya', '2026-08-05', '2026-08-07', 8000, 'Scheduled'),
    (3, 'Cappadocia Electronic Sky', 'Nevsehir', '2026-09-18', '2026-09-20', 15000, 'Scheduled'),
    (4, 'Aegean Indie Vibes', 'Izmir', '2026-06-12', '2026-06-14', 18000, 'Completed'),
    (5, 'Ankara Symphony & Metal Open', 'Ankara', '2026-10-02', '2026-10-04', 20000, 'Scheduled');

INSERT INTO artists (artist_id, artist_name, genre, country, contact_email)
VALUES
    (1, 'Duman', 'Rock', 'Turkey', 'booking@dumanmusic.example.com'),
    (2, 'Mor ve Ötesi', 'Rock', 'Turkey', 'contact@morveotesi.example.com'),
    (3, 'Arctic Echoes', 'Indie', 'UK', 'mgmt@arcticechoes.example.com'),
    (4, 'Anatolian Pulse', 'Electronic', 'Turkey', 'info@anatolianpulse.example.com'),
    (5, 'Blue Note Quartet', 'Jazz', 'USA', 'agency@bluenotequartet.example.com'),
    (6, 'Nordic Storm', 'Metal', 'Sweden', 'tour@nordicstorm.example.com'),
    (7, 'Luna Sol', 'Pop', 'Spain', 'booking@lunasol.example.com'),
    (8, 'Bosphorus Brass', 'Jazz', 'Turkey', 'hello@bosphorusbrass.example.com');

INSERT INTO attendees (attendee_id, first_name, last_name, email, phone, birth_date, registration_date)
VALUES
    (1, 'Ahmet', 'Yilmaz', 'ahmet.yilmaz@example.com', '+90-532-100-1001', '2001-04-15', '2026-03-01'),
    (2, 'Zeynep', 'Kaya', 'zeynep.kaya@example.com', '+90-533-100-1002', '2003-09-22', '2026-03-10'),
    (3, 'Mehmet', 'Demir', 'mehmet.demir@example.com', '+90-535-100-1003', '1995-11-08', '2026-03-12'),
    (4, 'Elif', 'Celik', 'elif.celik@example.com', '+90-536-100-1004', '2004-01-30', '2026-04-05'),
    (5, 'Can', 'Ozturk', 'can.ozturk@example.com', '+90-537-100-1005', '1988-07-19', '2026-04-18'),
    (6, 'Selin', 'Arslan', 'selin.arslan@example.com', '+90-538-100-1006', '2002-12-03', '2026-05-01'),
    (7, 'Burak', 'Sahin', 'burak.sahin@example.com', '+90-539-100-1007', '1999-05-14', '2026-05-14'),
    (8, 'Defne', 'Aydin', 'defne.aydin@example.com', '+90-541-100-1008', '2005-05-20', '2026-05-20'),
    (9, 'Emre', 'Koc', 'emre.koc@example.com', '+90-542-100-1009', '1992-08-14', '2026-06-01'),
    (10, 'Ece', 'Yildiz', 'ece.yildiz@example.com', '+90-543-100-1010', '2000-10-29', '2026-06-15');

INSERT INTO stages (stage_id, festival_id, stage_name, capacity, stage_type)
VALUES
    (101, 1, 'Bosphorus Main Stage', 18000, 'open-air'),
    (102, 1, 'Alternative Cliff Stage', 7000, 'open-air'),
    (201, 2, 'Harbor Jazz Stage', 5000, 'open-air'),
    (202, 2, 'Acoustic Lounge Hall', 3000, 'indoor'),
    (301, 3, 'Valley Sunrise Arena', 12000, 'open-air'),
    (401, 4, 'Sunset Beach Stage', 15000, 'open-air'),
    (501, 5, 'Capital Thunder Dome', 16000, 'indoor');

INSERT INTO performances (performance_id, festival_id, stage_id, artist_id, performance_date, start_time, end_time, performance_fee, is_headliner)
VALUES
    (1001, 1, 101, 1, '2026-07-10', '21:30:00', '23:30:00', 85000.00, TRUE),
    (1002, 1, 101, 2, '2026-07-11', '21:00:00', '23:00:00', 80000.00, TRUE),
    (1003, 1, 102, 3, '2026-07-11', '19:00:00', '20:30:00', 45000.00, FALSE),
    (1004, 1, 102, 4, '2026-07-12', '20:00:00', '22:00:00', 60000.00, FALSE),
    (1005, 2, 201, 5, '2026-08-05', '20:00:00', '22:00:00', 55000.00, TRUE),
    (1006, 2, 202, 5, '2026-08-06', '19:00:00', '20:30:00', 45000.00, FALSE),
    (1007, 2, 202, 8, '2026-08-06', '20:30:00', '22:00:00', 50000.00, FALSE),
    (1008, 3, 301, 7, '2026-09-19', '20:00:00', '22:00:00', 25000.00, FALSE),
    (1009, 4, 401, 3, '2026-06-13', '21:00:00', '22:45:00', 40000.00, TRUE),
    (1010, 5, 501, 6, '2026-10-03', '21:30:00', '23:30:00', 70000.00, TRUE);

INSERT INTO tickets (ticket_id, festival_id, attendee_id, ticket_type, price, purchase_date, payment_status)
VALUES
    (5001, 1, 1, 'VIP', 4500.00, '2026-05-10', 'paid'),
    (5002, 1, 2, 'STUDENT', 1200.00, '2026-05-12', 'paid'),
    (5003, 1, 3, 'REGULAR', 2500.00, '2026-05-15', 'paid'),
    (5004, 1, 4, 'EARLY BIRD', 1800.00, '2026-04-10', 'paid'),
    (5005, 1, 5, 'VIP', 4500.00, '2026-06-01', 'paid'),
    (5006, 2, 6, 'VIP', 3800.00, '2026-06-01', 'paid'),
    (5007, 2, 7, 'REGULAR', 2000.00, '2026-06-25', 'paid'),
    (5008, 2, 8, 'STUDENT', 1000.00, '2026-07-02', 'paid'),
    (5009, 3, 1, 'REGULAR', 2800.00, '2026-07-15', 'paid'),
    (5010, 3, 3, 'STUDENT', 1400.00, '2026-07-18', 'paid'),
    (5011, 4, 9, 'VIP', 5000.00, '2026-08-01', 'paid'),
    (5012, 4, 2, 'EARLY BIRD', 1500.00, '2026-04-01', 'paid'),
    (5013, 4, 5, 'REGULAR', 2200.00, '2026-05-04', 'paid'),
    (5014, 5, 10, 'VIP', 4000.00, '2026-05-18', 'paid'),
    (5015, 5, 4, 'STUDENT', 1300.00, '2026-08-10', 'pending');

INSERT INTO sponsors (sponsor_id, festival_id, company_name, industry, sponsorship_tier, sponsorship_amount)
VALUES
    (901, 1, 'RedWings Energy', 'Beverage', 'Platinum', 150000.00),
    (902, 1, 'StreamWave Music', 'Technology', 'Gold', 95000.00),
    (903, 2, 'Mediterranean Airlines', 'Aviation', 'Platinum', 110000.00),
    (904, 2, 'Riviera Bank', 'Finance', 'Silver', 45000.00),
    (905, 3, 'AeroTech Telecom', 'Telecom', 'Platinum', 130000.00),
    (906, 4, 'Aegean Brew Co.', 'Beverage', 'Gold', 75000.00),
    (907, 5, 'Anatolia Sound Systems', 'Audio Gear', 'Bronze', 30000.00);  
-- Update pending ticket payment status
UPDATE tickets
SET payment_status = 'paid'
WHERE ticket_id = 5015;

-- Remove cancelled sponsorship contract
DELETE FROM sponsors
WHERE sponsor_id = 907;
