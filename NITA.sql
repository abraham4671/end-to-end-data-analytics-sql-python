create database NITA;
use NITA;

CREATE TABLE north_india_trip (
    Place VARCHAR(50),
    State VARCHAR(50),
    Region VARCHAR(20),
    Avg_Temp_C INT,
    Avg_Stay_Days INT,
    Daily_Cost_INR INT,
    Crowd_Level VARCHAR(10),
    Altitude_m INT
);

INSERT INTO north_india_trip VALUES
('Shimla','Himachal Pradesh','Hill',15,2,2200,'High',2200),
('Manali','Himachal Pradesh','Hill',12,3,2500,'High',2050),
('Kasol','Himachal Pradesh','Hill',14,2,1800,'Medium',1650),
('Amritsar','Punjab','Plains',22,1,1800,'High',230),
('Jaipur','Rajasthan','Plains',24,2,2100,'High',430),
('Udaipur','Rajasthan','Plains',23,2,2200,'Medium',598),
('Rishikesh','Uttarakhand','Hill',20,2,1900,'Medium',372),
('Haridwar','Uttarakhand','Plains',25,1,1600,'High',314),
('Leh','Ladakh','Cold Desert',5,4,3200,'Low',3500),
('Srinagar','Jammu & Kashmir','Hill',13,3,2400,'Medium',1585),
('Varanasi','Uttar Pradesh','Plains',24,2,1700,'High',80),
('Agra','Uttar Pradesh','Plains',26,1,1600,'High',171);

SELECT * FROM north_india_trip;

SELECT Place, Daily_Cost_INR
FROM north_india_trip
WHERE Region='Hill';

SELECT AVG(Daily_Cost_INR) AS avg_cost
FROM north_india_trip;

SELECT Region, AVG(Daily_Cost_INR)
FROM north_india_trip
GROUP BY Region;

SELECT Place
FROM north_india_trip
WHERE Daily_Cost_INR >
 (SELECT AVG(Daily_Cost_INR) FROM north_india_trip);

DELIMITER /
CREATE PROCEDURE GetBudgetTrips()
BEGIN
 SELECT * FROM north_india_trip
 WHERE Daily_Cost_INR < 1800;
END;
DELIMITER //

CREATE TRIGGER cost_check
BEFORE INSERT ON north_india_trip
FOR EACH ROW
SET NEW.Daily_Cost_INR = ABS(NEW.Daily_Cost_INR);

