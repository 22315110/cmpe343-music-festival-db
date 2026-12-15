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
