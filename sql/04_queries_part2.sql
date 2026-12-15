SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS attendee_name,
    a.birth_date,
    EXTRACT(YEAR FROM a.birth_date) AS birth_year,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, a.birth_date)) AS current_age,
    t.ticket_type,
    t.price
FROM attendees a
INNER JOIN tickets t ON a.attendee_id = t.attendee_id
ORDER BY current_age DESC;

SELECT
    f.festival_name,
    f.start_date,
    f.end_date,
    (f.end_date - f.start_date) + 1 AS festival_duration_days,
    ROUND(AVG(EXTRACT(EPOCH FROM (p.end_time - p.start_time)) / 60), 1) AS avg_set_duration_minutes
FROM festivals f
INNER JOIN performances p ON f.festival_id = p.festival_id
GROUP BY f.festival_name, f.start_date, f.end_date
ORDER BY avg_set_duration_minutes DESC;

SELECT
    a.artist_name,
    f.festival_name,
    p.performance_date,
    p.performance_fee,
    (SELECT ROUND(AVG(performance_fee), 2) FROM performances) AS overall_avg_fee
FROM performances p
INNER JOIN artists a ON p.artist_id = a.artist_id
INNER JOIN festivals f ON p.festival_id = f.festival_id
WHERE p.performance_fee > (SELECT AVG(performance_fee) FROM performances)
ORDER BY p.performance_fee DESC;

SELECT
    attendee_id,
    first_name,
    last_name,
    email,
    phone
FROM attendees
WHERE attendee_id IN (
    SELECT attendee_id
    FROM tickets
    WHERE ticket_type = 'VIP'
)
ORDER BY last_name ASC;

SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS attendee_name,
    COUNT(t.ticket_id) AS tickets_bought,
    COALESCE(SUM(t.price), 0) AS total_spent,
    CASE
        WHEN COALESCE(SUM(t.price), 0) >= 6000 THEN 'High Spender'
        WHEN COALESCE(SUM(t.price), 0) >= 2500 THEN 'Medium Spender'
        ELSE 'Standard Spender'
    END AS customer_segment
FROM attendees a
LEFT JOIN tickets t ON a.attendee_id = t.attendee_id
GROUP BY a.attendee_id, a.first_name, a.last_name
ORDER BY total_spent DESC;

SELECT
    f.festival_name,
    a.artist_name,
    a.genre,
    p.performance_fee,
    RANK() OVER (PARTITION BY f.festival_name ORDER BY p.performance_fee DESC) AS fee_rank_in_festival
FROM performances p
INNER JOIN festivals f ON p.festival_id = f.festival_id
INNER JOIN artists a ON p.artist_id = a.artist_id
ORDER BY f.festival_name, fee_rank_in_festival;

WITH ticket_totals AS (
    SELECT festival_id, SUM(price) AS total_ticket_rev
    FROM tickets
    GROUP BY festival_id
),
sponsor_totals AS (
    SELECT festival_id, SUM(sponsorship_amount) AS total_sponsor_rev
    FROM sponsors
    GROUP BY festival_id
),
artist_costs AS (
    SELECT festival_id, SUM(performance_fee) AS total_artist_expense
    FROM performances
    GROUP BY festival_id
)
SELECT
    f.festival_name,
    f.city,
    COALESCE(tt.total_ticket_rev, 0) AS ticket_revenue,
    COALESCE(st.total_sponsor_rev, 0) AS sponsor_revenue,
    COALESCE(ac.total_artist_expense, 0) AS artist_cost,
    (COALESCE(tt.total_ticket_rev, 0) + COALESCE(st.total_sponsor_rev, 0) - COALESCE(ac.total_artist_expense, 0)) AS net_profit
FROM festivals f
LEFT JOIN ticket_totals tt ON f.festival_id = tt.festival_id
LEFT JOIN sponsor_totals st ON f.festival_id = st.festival_id
LEFT JOIN artist_costs ac ON f.festival_id = ac.festival_id
ORDER BY net_profit DESC;
