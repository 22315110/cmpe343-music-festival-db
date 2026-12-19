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
