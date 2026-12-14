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
daily_budget AS (
	SELECT 
		d.day_number,
		COUNT(*) AS receipt_lines,
		SUM(g.units_per_day) AS gift_units,
		SUM(g.units_per_day * g.unit_price) AS daily_total,
		SUM(SUM(g.units_per_day * g.unit_price))
			OVER (ORDER BY d.day_number) AS running_total,
			10000.00 - SUM(SUM(g.units_per_day * g.unit_price))
				OVER (ORDER BY d.day_number) AS remaining_budget
	FROM days AS d
	JOIN gifts AS g
		ON g.first_day <= d.day_number
	GROUP BY d.day_number
)
SELECT MIN(day_number) AS first_day_over_budget
FROM daily_budget
WHERE remaining_budget < 0;