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
),
stock (first_day, starting_stock) AS (
    VALUES
        (1, 12), (2, 24), (3, 24), (4, 40),
        (5, 30), (6, 36), (7, 42), (8, 40),
        (9, 36), (10, 30), (11, 22), (12, 12)         
),
demand AS (
    SELECT 
        d.day_number,
        g.first_day,
        g.gift_name,
        SUM(g.units_per_day) OVER (
            PARTITION BY g.first_day
            ORDER BY d.day_number
        ) AS cumulative_demand
    FROM days as d
    JOIN gifts as g
        ON g.first_day <= d.day_number
)
SELECT 
    d.gift_name,
    s.starting_stock,
    MAX(d.cumulative_demand) AS total_units_needed,
    MIN(d.day_number) FILTER (
        WHERE d.cumulative_demand > s.starting_stock
    ) AS first_shortage_day,
    GREATEST(max(d.cumulative_demand) - s.starting_stock, 0)
        AS extra_units_needed
FROM demand as d
JOIN stock AS s 
    ON s.first_day = d.first_day
GROUP BY d.gift_name, s.starting_stock
ORDER BY first_shortage_day NULLS LAST, d.gift_name;