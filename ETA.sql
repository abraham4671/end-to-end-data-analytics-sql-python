create database eta;
use eta;

CREATE TABLE eastern_trips (
  trip_id INT PRIMARY KEY,
  country VARCHAR(30),
  city VARCHAR(40),
  travel_month VARCHAR(15),
  days INT,
  transport VARCHAR(20),
  total_cost_usd INT,
  accommodation VARCHAR(20),
  daily_expense_usd INT,
  satisfaction_rating DECIMAL(2,1)
);

SELECT AVG(total_cost_usd) FROM eastern_trips;

SELECT * 
FROM eastern_trips
WHERE total_cost_usd >
      (SELECT AVG(total_cost_usd) FROM eastern_trips);

SELECT *
FROM eastern_trips t
WHERE total_cost_usd =
      (SELECT MAX(total_cost_usd)
       FROM eastern_trips
       WHERE country = t.country);
DELIMITER /
CREATE PROCEDURE AvgCostByCountry(IN cname VARCHAR(30))
BEGIN
  SELECT AVG(total_cost_usd)
  FROM eastern_trips
  WHERE country = cname;
END;

CREATE TRIGGER cost_check
BEFORE INSERT ON eastern_trips
FOR EACH ROW
SET NEW.total_cost_usd = IF(NEW.total_cost_usd < 0, 0, NEW.total_cost_usd);

