create database sita;
use sita;
CREATE TABLE trips (
    Trip_ID INT,
    Destination VARCHAR(100),
    Attraction_Type VARCHAR(50),
    Attraction_Name VARCHAR(100),
    Location_Type VARCHAR(50),
    Date_of_Visit DATE,
    Mode_of_Transport VARCHAR(50),
    Accommodation_Type VARCHAR(50),
    Accommodation_Rating INT,
    Travel_Duration INT,
    Total_Cost INT,
    Cost_Breakdown VARCHAR(255),
    Weather VARCHAR(50),
    Food_Options VARCHAR(255),
    Rating_of_Experience INT,
    Safety_Rating INT,
    Season VARCHAR(50)
);

INSERT INTO trips (Trip_ID, Destination, Attraction_Type, Attraction_Name, Location_Type, Date_of_Visit, Mode_of_Transport, Accommodation_Type, Accommodation_Rating, Travel_Duration, Total_Cost, Cost_Breakdown, Weather, Food_Options, Rating_of_Experience, Safety_Rating, Season)
VALUES (1, 'Chennai', 'Historical', 'Fort St. George', 'City', '2023-01-12', 'Train', '3-Star Hotel', 4, 2, 5000, 'Transport: 1500, Stay: 2500, Food: 1000', 'Sunny', 'Dosa, Vada', 8, 4, 'Winter'),

(2, 'Goa', 'Beach', 'Baga Beach', 'Coastal', '2023-02-20', 'Flight', '5-Star Resort', 5, 4, 15000, 'Transport: 5000, Stay: 8000, Food: 2000', 'Sunny', 'Seafood, Fish Curry', 9, 5, 'Summer'),

(3, 'Mumbai', 'Modern', 'Gateway of India', 'City', '2023-03-10', 'Bus', '4-Star Hotel', 4, 3, 7000, 'Transport: 1000, Stay: 4000, Food: 2000', 'Partly Cloudy', 'Pav Bhaji, Biryani', 7, 4, 'Monsoon'),

(4, 'Agra', 'Historical', 'Taj Mahal', 'City', '2023-04-25', 'Train', '3-Star Hotel', 4, 1, 4500, 'Transport: 1000, Stay: 2000, Food: 1500', 'Clear', 'Mughlai, Petha', 8, 5, 'Winter'),

(5, 'Delhi', 'Cultural', 'Qutub Minar', 'City', '2023-05-15', 'Car', '4-Star Hotel', 4, 2, 6000, 'Transport: 1500, Stay: 2500, Food: 1000', 'Hot', 'Chole Bhature, Paratha', 7, 3, 'Summer'),

(6, 'Kerala', 'Nature', 'Backwaters', 'Rural', '2023-06-10', 'Train', '5-Star Resort', 5, 5, 12000, 'Transport: 2500, Stay: 7000, Food: 1500', 'Rainy', 'Appam, Stew', 9, 5, 'Monsoon'),

(7, 'Rajasthan', 'Cultural', 'Jaipur Palace', 'City', '2023-07-05', 'Car', '3-Star Hotel', 4, 3, 8000, 'Transport: 2000, Stay: 3000, Food: 1500', 'Clear', 'Dal Baati Churma, Kachori', 8, 4, 'Summer'),

(8, 'Darjeeling', 'Nature', 'Tiger Hill', 'Hill Station', '2023-08-14', 'Train', '3-Star Hotel', 4, 3, 7000, 'Transport: 2000, Stay: 2500, Food: 1500', 'Cool', 'Momo, Thukpa', 8, 4, 'Winter'),

(9, 'Pune', 'Historical', 'Shaniwar Wada', 'City', '2023-09-20', 'Bus', '3-Star Hotel', 4, 2, 4000, 'Transport: 1000, Stay: 2000, Food: 1000', 'Sunny', 'Puran Poli, Vada Pav', 7, 3, 'Monsoon'),

(10, 'Bangalore', 'Modern', 'UB City Mall', 'City', '2023-10-30', 'Flight', '4-Star Hotel', 4, 3, 11000, 'Transport: 4000, Stay: 5000, Food: 2000', 'Partly Cloudy', 'Biryani, Dosa', 8, 4, 'Autumn');

SELECT * FROM trips;

SELECT * FROM trips WHERE Destination = 'Chennai' AND Season = 'Winter';

SELECT SUM(Total_Cost) AS Total_Travel_Cost FROM trips;

SELECT AVG(Rating_of_Experience) AS Average_Experience_Rating FROM trips;

SELECT * FROM trips WHERE Accommodation_Rating >= 4;

SET SQL_SAFE_UPDATES = 0;
UPDATE trips 
SET Rating_of_Experience = 9 
WHERE Trip_ID = 1;
SET SQL_SAFE_UPDATES = 1;

DELETE FROM trips WHERE Trip_ID = 1;

SELECT * FROM trips ORDER BY Rating_of_Experience DESC;

SELECT * FROM trips ORDER BY Date_of_Visit;

SELECT Destination, COUNT(*) AS Number_of_Trips FROM trips GROUP BY Destination;

SELECT AVG(Rating_of_Experience) AS Average_Rating FROM trips;

SELECT SUM(Total_Cost) AS Total_Spent FROM trips;

SELECT MAX(Travel_Duration) AS Longest_Trip, MIN(Travel_Duration) AS Shortest_Trip FROM trips;

SELECT Destination, AVG(Rating_of_Experience) AS Average_Rating 
FROM trips 
GROUP BY Destination;

SELECT Destination, AVG(Rating_of_Experience) AS Average_Rating 
FROM trips 
GROUP BY Destination 
HAVING AVG(Rating_of_Experience) > 7;

SELECT * FROM trips WHERE Attraction_Name LIKE '%Fort%';

SELECT * FROM trips LIMIT 5;

SELECT * FROM trips 
WHERE Destination = 'Chennai' OR Rating_of_Experience > 7;

SELECT DISTINCT Season FROM trips;

SELECT * FROM trips WHERE Date_of_Visit BETWEEN '2023-01-01' AND '2023-01-31';

SELECT Destination, COUNT(*) AS Number_of_Trips, AVG(Rating_of_Experience) AS Average_Rating
FROM trips
WHERE Season = 'Winter'
GROUP BY Destination
HAVING AVG(Rating_of_Experience) > 7
ORDER BY Number_of_Trips DESC;

-- Create the table
CREATE TABLE accommodation_reviews (
    Review_ID INT PRIMARY KEY,
    Trip_ID INT,
    Review_Rating INT,
    Review_Comment VARCHAR(255)
);

-- Insert initial rows
INSERT INTO accommodation_reviews (Review_ID, Trip_ID, Review_Rating, Review_Comment) 
VALUES
(1, 1, 4, 'Nice stay, good location.'),
(2, 2, 5, 'Excellent experience!'),
(3, 3, 3, 'Room was a bit small.'),
(4, 4, 5, 'Great service, would stay again!'),
(5, 5, 2, 'Not satisfied, the room was dirty.'),
(6, 6, 4, 'Good value for money.'),
(7, 7, 3, 'Average stay, nothing special.'),
(8, 8, 4, 'Nice hotel, but the bathroom could be better.'),
(9, 9, 5, 'Fantastic, loved every minute of it!'),
(10, 10, 2, 'The AC didn’t work, not impressed.'),
(11, 11, 4, 'Comfortable and clean, but a bit noisy.'),
(12, 12, 3, 'Decent stay, but expected more for the price.');

SELECT trips.Trip_ID, trips.Destination, trips.Accommodation_Type, accommodation_reviews.Review_Rating, accommodation_reviews.Review_Comment
FROM trips
INNER JOIN accommodation_reviews
ON trips.Trip_ID = accommodation_reviews.Trip_ID;

SELECT trips.Trip_ID, trips.Destination, trips.Accommodation_Type, accommodation_reviews.Review_Rating, accommodation_reviews.Review_Comment
FROM trips
LEFT JOIN accommodation_reviews
ON trips.Trip_ID = accommodation_reviews.Trip_ID;

SELECT trips.Trip_ID, trips.Destination, trips.Accommodation_Type, accommodation_reviews.Review_Rating, accommodation_reviews.Review_Comment
FROM trips
RIGHT JOIN accommodation_reviews
ON trips.Trip_ID = accommodation_reviews.Trip_ID;

SELECT trips.Trip_ID, 
       trips.Destination, 
       trips.Accommodation_Type, 
       accommodation_reviews.Review_Rating, 
       accommodation_reviews.Review_Comment
FROM trips
LEFT JOIN accommodation_reviews
ON trips.Trip_ID = accommodation_reviews.Trip_ID

UNION

SELECT trips.Trip_ID, 
       trips.Destination, 
       trips.Accommodation_Type, 
       accommodation_reviews.Review_Rating, 
       accommodation_reviews.Review_Comment
FROM trips
RIGHT JOIN accommodation_reviews
ON trips.Trip_ID = accommodation_reviews.Trip_ID;

SELECT t.Destination, t.Accommodation_Type, r.Review_Rating, r.Review_Comment
FROM trips t
INNER JOIN accommodation_reviews r
ON t.Trip_ID = r.Trip_ID;

SELECT A.Trip_ID AS Trip1, B.Trip_ID AS Trip2, A.Destination
FROM trips A, trips B
WHERE A.Destination = B.Destination AND A.Trip_ID != B.Trip_ID;

SELECT Trip_ID, Destination, Total_Cost
FROM trips
WHERE Total_Cost > (
    SELECT AVG(Total_Cost)
    FROM trips
);

SELECT Trip_ID, Destination, Rating_of_Experience,
       (SELECT AVG(Rating_of_Experience) FROM trips) AS Average_Rating
FROM trips;

SELECT t.Destination, t.Trip_ID, t.Rating_of_Experience
FROM trips t
INNER JOIN (
    SELECT Destination, MAX(Rating_of_Experience) AS Max_Rating
    FROM trips
    GROUP BY Destination
) AS max_ratings
ON t.Destination = max_ratings.Destination
AND t.Rating_of_Experience = max_ratings.Max_Rating;

SELECT Destination, COUNT(*) AS Number_of_Trips
FROM trips
GROUP BY Destination
HAVING COUNT(*) > (
    SELECT 2
);

SELECT Trip_ID, Destination, Total_Cost
FROM trips t1
WHERE Total_Cost > (
    SELECT AVG(Total_Cost)
    FROM trips t2
    WHERE t1.Destination = t2.Destination
);

SELECT Trip_ID, Destination, Accommodation_Rating
FROM trips
WHERE Destination IN (
    SELECT DISTINCT Destination
    FROM trips
    WHERE Accommodation_Rating >= 4
);

DELIMITER $$

CREATE PROCEDURE GetTripsByDestination (IN destination_name VARCHAR(100))
BEGIN
    SELECT * FROM trips WHERE Destination = destination_name;
END$$

DELIMITER ;

SHOW PROCEDURE STATUS WHERE Db = 'sita';

CALL GetTripsByDestination('Chennai');

DELIMITER $$

CREATE PROCEDURE GetTripDetails(IN trip_id INT, OUT destination VARCHAR(255), OUT cost DECIMAL(10,2))
BEGIN
    -- Ensure that only one row is returned by using LIMIT 1
    SELECT destination, cost
    INTO destination, cost
    FROM trips
    WHERE trip_id = trip_id
    LIMIT 1;
END $$

DELIMITER ;

CALL GetTripDetails(1, @destination, @cost);

DELIMITER $$
CREATE PROCEDURE GetTripsByDestination (IN destination_name VARCHAR(100))
BEGIN
    SELECT Trip_ID, Destination, Accommodation_Type
    FROM trips
    WHERE Destination = destination_name;
END$$
DELIMITER ;

DROP PROCEDURE GetTripsByDestination;

DELIMITER $$

CREATE PROCEDURE SafeTripInsert (IN trip_id INT, IN destination VARCHAR(100))
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'An error occurred during the insertion!';
    END;

    INSERT INTO trips (Trip_ID, Destination)
    VALUES (trip_id, destination);
    
    SELECT 'Trip inserted successfully!';
END $$

DELIMITER ;

CREATE TABLE trips_audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Trip_ID INT,
    Old_Rating INT,
    New_Rating INT,
    Change_Date DATETIME,
    Action VARCHAR(50)
);

DELIMITER $$

CREATE TRIGGER RatingUpdateAudit
AFTER UPDATE ON trips
FOR EACH ROW
BEGIN
    -- Check if the Rating_of_Experience has changed
    IF OLD.Rating_of_Experience != NEW.Rating_of_Experience THEN
        INSERT INTO trips_audit (Trip_ID, Old_Rating, New_Rating, Change_Date, Action)
        VALUES (OLD.Trip_ID, OLD.Rating_of_Experience, NEW.Rating_of_Experience, NOW(), 'Rating Updated');
    END IF;
END $$

DELIMITER ;

UPDATE trips
SET Rating_of_Experience = 9
WHERE Trip_ID = 1;

DELIMITER $$

CREATE TRIGGER CheckTotalCost
BEFORE INSERT ON trips
FOR EACH ROW
BEGIN
    IF NEW.Total_Cost > 100000 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total cost exceeds the maximum allowed limit!';
    END IF;
END $$

DELIMITER ;

CREATE TABLE destinations (
    Destination VARCHAR(100),
    Total_Cost INT
);

DELIMITER $$

CREATE TRIGGER UpdateDestinationCostAfterInsert
AFTER INSERT ON trips
FOR EACH ROW
BEGIN
    DECLARE total INT;

    -- Calculate the new total cost for the destination
    SELECT SUM(Total_Cost) INTO total
    FROM trips
    WHERE Destination = NEW.Destination;

    -- Update the total cost in the destinations table
    UPDATE destinations
    SET Total_Cost = total
    WHERE Destination = NEW.Destination;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER UpdateDestinationCostAfterUpdate
AFTER UPDATE ON trips
FOR EACH ROW
BEGIN
    DECLARE total INT;

    -- Calculate the new total cost for the destination
    SELECT SUM(Total_Cost) INTO total
    FROM trips
    WHERE Destination = NEW.Destination;

    -- Update the total cost in the destinations table
    UPDATE destinations
    SET Total_Cost = total
    WHERE Destination = NEW.Destination;
END $$

DELIMITER ;

DROP TRIGGER IF EXISTS RatingUpdateAudit;
