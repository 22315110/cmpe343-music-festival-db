-- Query 1: Ticket sales count and total revenue by ticket type
SELECT
    ticket_type,
    COUNT(*) AS total_tickets_sold,
    SUM(price) AS total_revenue
FROM tickets
GROUP BY ticket_type
ORDER BY total_revenue DESC;

-- Query 2: Total and average sponsorship amount by tier
SELECT
    sponsorship_tier,
    COUNT(*) AS sponsor_count,
    SUM(sponsorship_amount) AS total_sponsorship,
    ROUND(AVG(sponsorship_amount), 2) AS avg_sponsorship
FROM sponsors
GROUP BY sponsorship_tier
ORDER BY total_sponsorship DESC;

-- Query 3: Ticket sales and revenue per festival
SELECT
    f.festival_name,
    f.city,
    COUNT(t.ticket_id) AS tickets_sold,
    SUM(t.price) AS ticket_revenue,
    ROUND(AVG(t.price), 2) AS avg_ticket_price
FROM festivals f
INNER JOIN tickets t ON f.festival_id = t.festival_id
GROUP BY f.festival_name, f.city
ORDER BY ticket_revenue DESC;

-- Query 4: Number of concerts and total earnings per artist
SELECT
    a.artist_name,
    a.genre,
    COUNT(p.performance_id) AS concert_count,
    SUM(p.performance_fee) AS total_earnings
FROM artists a
INNER JOIN performances p ON a.artist_id = p.artist_id
GROUP BY a.artist_name, a.genre
ORDER BY total_earnings DESC;

-- Query 5: Festivals with total artist cost above 75000
SELECT
    f.festival_name,
    f.city,
    COUNT(p.performance_id) AS total_performances,
    SUM(p.performance_fee) AS total_artist_cost
FROM festivals f
INNER JOIN performances p ON f.festival_id = p.festival_id
GROUP BY f.festival_name, f.city
HAVING SUM(p.performance_fee) > 75000
ORDER BY total_artist_cost DESC;

-- Query 6: Full concert schedule joining 4 tables
SELECT
    f.festival_name,
    s.stage_name,
    a.artist_name,
    a.genre,
    p.performance_date,
    p.start_time,
    p.performance_fee,
    p.is_headliner
FROM performances p
INNER JOIN festivals f ON p.festival_id = f.festival_id
INNER JOIN stages s ON p.stage_id = s.stage_id
INNER JOIN artists a ON p.artist_id = a.artist_id
ORDER BY p.performance_date ASC, p.start_time ASC;

-- Query 7: Attendee badge names and name lengths
SELECT
    attendee_id,
    UPPER(CONCAT(first_name, ' ', last_name)) AS badge_full_name,
    LOWER(email) AS clean_email,
    LENGTH(CONCAT(first_name, last_name)) AS name_char_length
FROM attendees
ORDER BY badge_full_name ASC;

-- Query 8: Promotional artist and stage labels
SELECT
    CONCAT(UPPER(a.artist_name), ' [', UPPER(LEFT(a.country, 3)), '] - ', a.genre) AS promo_artist_banner,
    f.festival_name,
    UPPER(s.stage_name) AS stage_banner
FROM performances p
INNER JOIN artists a ON p.artist_id = a.artist_id
INNER JOIN festivals f ON p.festival_id = f.festival_id
INNER JOIN stages s ON p.stage_id = s.stage_id
ORDER BY f.festival_name, promo_artist_banner;
