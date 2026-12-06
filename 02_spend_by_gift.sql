WITH gifts (first_day, gift_name, units_per_day, unit_price) AS (
	VALUES
		(1, 'Partridge in a pear tree', 1, 25.00),
		(2, 'Turtle dove', 2, 15.00),
		(3, 'French hen', 3, 20.00),
        (4,  'Calling bird',  4,  10.00),
        (5,  'Gold ring',     5, 100.00),
        (6,  'Laying goose',  6,  30.00),
        (7,  'Swimming swan', 7,  50.00),
        (8,  'Milking maid',  8,  20.00),
        (9,  'Dancing lady',  9,  75.00),
        (10, 'Leaping lord', 10,  80.00),
        (11, 'Piper',        11,  90.00),
        (12, 'Drummer',      12, 100.00)		
),
days (day_number) AS (
	SELECT generate_series(1, 12)
)
SELECT
    g.gift_name,
    COUNT(*) AS days_given,
    SUM(g.units_per_day) AS total_units,
    SUM(g.units_per_day * g.unit_price) AS total_spend,
    ROUND(
        100.0 * SUM(g.units_per_day * g.unit_price)
        / SUM(SUM(g.units_per_day * g.unit_price)) OVER (),
        2
    ) AS pct_of_total_spend
FROM days AS d
JOIN gifts AS g
    ON g.first_day <= d.day_number
GROUP BY g.gift_name
ORDER BY total_spend DESC;