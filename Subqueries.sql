CREATE DATABASE MY_WorldDB;
USE My_WorldDB;

CREATE TABLE country (
    Code CHAR(3) PRIMARY KEY,
    Name VARCHAR(50),
    Continent VARCHAR(20),
    Region VARCHAR(50),
    Population INT,
    GNP DECIMAL(10,2),
    LifeExpectancy DECIMAL(3,1)
);
INSERT INTO country VALUES 
('USA', 'United States', 'North America', 'North America', 331000000, 21000.00, 78.9),
('CAN', 'Canada', 'North America', 'North America', 38000000, 1600.00, 82.3),
('IND', 'India', 'Asia', 'Southern Asia', 1380000000, 2800.00, 69.7),
('CHN', 'China', 'Asia', 'Eastern Asia', 1400000000, 14000.00, 76.9),
('GBR', 'United Kingdom', 'Europe', 'British Islands', 67000000, 2800.00, 81.2);

CREATE TABLE city (
    ID INT PRIMARY KEY,
    Name VARCHAR(50),
    CountryCode CHAR(3),
    Population INT
);
INSERT INTO city VALUES 
(1, 'New York', 'USA', 8000000), 
(2, 'Los Angeles', 'USA', 3900000),
(3, 'Toronto', 'CAN', 2700000), 
(4, 'Mumbai', 'IND', 12000000),
(5, 'London', 'GBR', 8900000);

CREATE TABLE countrylanguage (
    CountryCode CHAR(3),
    Language VARCHAR(30),
    IsOfficial ENUM('T','F'),
    PRIMARY KEY (CountryCode, Language)
);
INSERT INTO countrylanguage VALUES 
('USA', 'English', 'T'), 
('CAN', 'French', 'T'), 
('IND', 'Hindi', 'T'), 
('GBR', 'English', 'T');


USE My_WorldDB;
SELECT CountryCode, COUNT(*) AS CityCount FROM city GROUP BY CountryCode;

SELECT Continent, COUNT(*) FROM country GROUP BY Continent HAVING COUNT(*) > 1;

SELECT Region, SUM(Population) FROM country GROUP BY Region HAVING SUM(Population) > 200000000;

SELECT Continent, AVG(GNP) AS AvgGNP FROM country GROUP BY Continent ORDER BY AvgGNP DESC LIMIT 5;

SELECT c.Continent, COUNT(cl.Language) FROM country c 
JOIN countrylanguage cl ON c.Code = cl.CountryCode 
WHERE cl.IsOfficial = 'T' GROUP BY c.Continent;

SELECT Continent, MAX(GNP), MIN(GNP) FROM country GROUP BY Continent;

SELECT CountryCode, AVG(Population) FROM city GROUP BY CountryCode ORDER BY AVG(Population) DESC LIMIT 1;

SELECT co.Continent, AVG(ci.Population) FROM country co 
JOIN city ci ON co.Code = ci.CountryCode 
GROUP BY co.Continent HAVING AVG(ci.Population) > 200000;

SELECT Continent, SUM(Population), AVG(LifeExpectancy) FROM country GROUP BY Continent ORDER BY AVG(LifeExpectancy) DESC;

SELECT Continent, AVG(LifeExpectancy) FROM country GROUP BY Continent 
HAVING SUM(Population) > 200000000 ORDER BY AVG(LifeExpectancy) DESC LIMIT 3;