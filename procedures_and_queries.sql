USE vacation_planner;

-- View summarizing total planned expenses vs allocated budget per trip
CREATE OR REPLACE VIEW vw_trip_budget_summary AS
SELECT 
    t.trip_id,
    t.trip_name,
    t.start_date,
    t.end_date,
    t.total_budget,
    COALESCE(acc.accommodation_total, 0) AS accommodation_cost,
    COALESCE(act.activities_total, 0) AS activities_cost,
    (t.total_budget - COALESCE(acc.accommodation_total, 0) - COALESCE(act.activities_total, 0)) AS remaining_budget
FROM trips t
LEFT JOIN (
    SELECT d.trip_id, SUM(a.total_cost) AS accommodation_total
    FROM destinations d
    JOIN accommodations a ON d.destination_id = a.destination_id
    GROUP BY d.trip_id
) acc ON t.trip_id = acc.trip_id
LEFT JOIN (
    SELECT d.trip_id, SUM(i.estimated_cost) AS activities_total
    FROM destinations d
    JOIN itinerary_items i ON d.destination_id = i.destination_id
    GROUP BY d.trip_id
) act ON t.trip_id = act.trip_id;

-- Stored procedure to safely add an itinerary activity within destination dates
DELIMITER //
CREATE PROCEDURE sp_add_itinerary_item(
    IN p_destination_id INT,
    IN p_activity_date DATE,
    IN p_start_time TIME,
    IN p_title VARCHAR(150),
    IN p_category VARCHAR(20),
    IN p_cost DECIMAL(8,2)
)
BEGIN
    DECLARE v_arr DATE;
    DECLARE v_dep DATE;

    SELECT arrival_date, departure_date INTO v_arr, v_dep
    FROM destinations
    WHERE destination_id = p_destination_id;

    IF p_activity_date < v_arr OR p_activity_date > v_dep THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Activity date must fall within the destination arrival and departure dates.';
    ELSE
        INSERT INTO itinerary_items (destination_id, activity_date, start_time, activity_title, category, estimated_cost)
        VALUES (p_destination_id, p_activity_date, p_start_time, p_title, p_category, p_cost);
    END IF;
END //
DELIMITER ;

-- Query: Full chronological schedule for a given trip
SELECT 
    d.city,
    d.country,
    i.activity_date,
    i.start_time,
    i.activity_title,
    i.category,
    i.estimated_cost
FROM destinations d
JOIN itinerary_items i ON d.destination_id = i.destination_id
WHERE d.trip_id = 1
ORDER BY i.activity_date ASC, i.start_time ASC;
