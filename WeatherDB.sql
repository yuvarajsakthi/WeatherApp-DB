-- Database create
CREATE DATABASE WeatherDB;
GO

USE WeatherDB;
GO

-- Locations table
CREATE TABLE Locations (
    LocationID INT PRIMARY KEY,
    CityName NVARCHAR(100) NOT NULL,
    CountryCode NVARCHAR(10) NOT NULL,
    Latitude DECIMAL(9,6) NOT NULL,
    Longitude DECIMAL(9,6) NOT NULL,
    Timezone INT,
    DateAdded DATETIME DEFAULT GETDATE(),
    LastUpdated DATETIME
);

-- Current weather table
CREATE TABLE CurrentWeather (
    WeatherID INT IDENTITY(1,1) PRIMARY KEY,
    LocationID INT NOT NULL,
    ObservationTime DATETIME NOT NULL,
    Temperature DECIMAL(5,2) NOT NULL,
    FeelsLike DECIMAL(5,2) NOT NULL,
    TempMin DECIMAL(5,2),
    TempMax DECIMAL(5,2),
    Pressure INT,
    Humidity INT,
    SeaLevel INT,
    GroundLevel INT,
    Visibility INT,
    WindSpeed DECIMAL(6,2),
    WindDirection INT,
    WindGust DECIMAL(6,2),
    CloudCoverage INT,
    Sunrise DATETIME,
    Sunset DATETIME,
    WeatherConditionID INT,
    LastUpdated DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_CurrentWeather_Location FOREIGN KEY (LocationID) REFERENCES Locations(LocationID),
    CONSTRAINT FK_CurrentWeather_Condition FOREIGN KEY (WeatherConditionID) REFERENCES WeatherConditions(ConditionID)
);

-- Weather conditions reference table
CREATE TABLE WeatherConditions (
    ConditionID INT PRIMARY KEY,
    MainCategory NVARCHAR(50) NOT NULL,
    Description NVARCHAR(100) NOT NULL,
    IconCode NVARCHAR(10) NOT NULL
);

-- Insert sample locations
INSERT INTO Locations (LocationID, CityName, CountryCode, Latitude, Longitude, Timezone, LastUpdated)
VALUES 
(1277333, 'Bengaluru', 'IN', 12.9762, 77.6033, 19800, '2025-06-17 08:00:00'),
(1850147, 'Tokyo', 'JP', 35.6895, 139.6917, 32400, '2025-06-17 08:00:00'),
(5128581, 'New York', 'US', 40.7128, -74.0060, -14400, '2025-06-17 08:00:00'),
(2643743, 'London', 'GB', 51.5074, -0.1278, 3600, '2025-06-17 08:00:00');

-- Insert weather conditions
INSERT INTO WeatherConditions (ConditionID, MainCategory, Description, IconCode)
VALUES
(200, 'Thunderstorm', 'thunderstorm with light rain', '11d'),
(300, 'Drizzle', 'light intensity drizzle', '09d'),
(500, 'Rain', 'light rain', '10d'),
(600, 'Snow', 'light snow', '13d'),
(701, 'Mist', 'mist', '50d'),
(711, 'Smoke', 'smoke', '50d'),
(721, 'Haze', 'haze', '50d'),
(731, 'Dust', 'sand/dust whirls', '50d'),
(741, 'Fog', 'fog', '50d'),
(800, 'Clear', 'clear sky', '01d'),
(801, 'Clouds', 'few clouds', '02d'),
(802, 'Clouds', 'scattered clouds', '03d'),
(803, 'Clouds', 'broken clouds', '04d'),
(804, 'Clouds', 'overcast clouds', '04d');

-- Insert current weather data for multiple cities and times
INSERT INTO CurrentWeather (LocationID, ObservationTime, Temperature, FeelsLike, TempMin, TempMax, Pressure, Humidity, 
                           Visibility, WindSpeed, WindDirection, WindGust, CloudCoverage, Sunrise, Sunset, WeatherConditionID)
VALUES
-- Bengaluru (1277333)
(1277333, '2025-06-17 00:00:00', 24.5, 26.8, 24.0, 25.2, 1009, 78, 8000, 3.2, 120, 5.1, 20, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 800),
(1277333, '2025-06-17 03:00:00', 23.8, 25.9, 23.5, 24.8, 1010, 82, 7500, 2.8, 110, 4.8, 15, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 800),
(1277333, '2025-06-17 06:00:00', 25.2, 27.5, 24.8, 26.5, 1011, 75, 9000, 3.5, 130, 5.5, 25, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 801),
(1277333, '2025-06-17 09:00:00', 28.7, 31.2, 27.5, 30.0, 1010, 65, 10000, 4.2, 150, 6.8, 30, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 801),
(1277333, '2025-06-17 12:00:00', 32.5, 36.8, 31.0, 34.2, 1008, 58, 10000, 5.1, 180, 8.2, 45, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 802),
(1277333, '2025-06-17 15:00:00', 31.8, 35.2, 30.5, 33.5, 1009, 62, 9500, 4.8, 170, 7.5, 60, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 803),
(1277333, '2025-06-17 18:00:00', 29.5, 32.8, 28.8, 30.5, 1010, 70, 8500, 3.8, 160, 6.2, 50, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 803),
(1277333, '2025-06-17 21:00:00', 26.8, 29.5, 26.2, 27.5, 1011, 78, 8000, 3.0, 140, 5.0, 30, '2025-06-17 05:55:00', '2025-06-17 18:45:00', 801),

-- Tokyo (1850147)
(1850147, '2025-06-17 00:00:00', 22.3, 24.1, 21.5, 23.0, 1012, 75, 10000, 4.5, 90, 7.2, 10, '2025-06-17 04:30:00', '2025-06-17 19:00:00', 800),
(1850147, '2025-06-17 06:00:00', 24.8, 26.5, 23.8, 25.5, 1013, 70, 10000, 5.2, 100, 8.1, 15, '2025-06-17 04:30:00', '2025-06-17 19:00:00', 801),
(1850147, '2025-06-17 12:00:00', 28.5, 30.8, 27.0, 29.5, 1011, 65, 10000, 6.0, 110, 9.5, 20, '2025-06-17 04:30:00', '2025-06-17 19:00:00', 801),
(1850147, '2025-06-17 18:00:00', 26.2, 28.5, 25.5, 27.0, 1012, 72, 9500, 4.8, 95, 7.8, 25, '2025-06-17 04:30:00', '2025-06-17 19:00:00', 801),

-- New York (5128581)
(5128581, '2025-06-17 00:00:00', 18.5, 19.8, 17.8, 19.2, 1015, 65, 10000, 5.5, 270, 8.8, 30, '2025-06-17 05:30:00', '2025-06-17 20:30:00', 801),
(5128581, '2025-06-17 06:00:00', 20.2, 21.5, 19.5, 21.0, 1014, 60, 10000, 6.2, 280, 9.5, 40, '2025-06-17 05:30:00', '2025-06-17 20:30:00', 802),
(5128581, '2025-06-17 12:00:00', 25.8, 27.2, 24.5, 26.5, 1012, 55, 10000, 7.0, 290, 10.8, 50, '2025-06-17 05:30:00', '2025-06-17 20:30:00', 802),
(5128581, '2025-06-17 18:00:00', 23.5, 25.0, 22.8, 24.2, 1013, 58, 9500, 6.5, 275, 10.0, 45, '2025-06-17 05:30:00', '2025-06-17 20:30:00', 803),

-- London (2643743)
(2643743, '2025-06-17 00:00:00', 15.2, 16.0, 14.5, 15.8, 1018, 72, 9000, 4.0, 210, 6.5, 80, '2025-06-17 04:45:00', '2025-06-17 21:15:00', 803),
(2643743, '2025-06-17 06:00:00', 16.8, 17.5, 16.0, 17.2, 1017, 68, 8500, 4.5, 220, 7.2, 85, '2025-06-17 04:45:00', '2025-06-17 21:15:00', 804),
(2643743, '2025-06-17 12:00:00', 19.5, 20.2, 18.8, 20.0, 1016, 62, 8000, 5.2, 230, 8.0, 90, '2025-06-17 04:45:00', '2025-06-17 21:15:00', 804),
(2643743, '2025-06-17 18:00:00', 17.8, 18.5, 17.2, 18.2, 1017, 65, 8500, 4.8, 225, 7.5, 85, '2025-06-17 04:45:00', '2025-06-17 21:15:00', 803);

-- ANALYTICS QUERIES --
-- Basic Weather Analysis --
-- Current weather for a city
SELECT 
    l.CityName, l.CountryCode,
    c.Temperature, c.FeelsLike, w.Description AS WeatherCondition,
    c.Humidity, c.WindSpeed
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
WHERE l.CityName = 'Bengaluru'
ORDER BY c.ObservationTime DESC;

-- Temperature comparison across cities
SELECT 
    l.CityName,
    c.Temperature,
    RANK() OVER (ORDER BY c.Temperature DESC) AS TempRank
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE c.ObservationTime > DATEADD(HOUR, -1, GETDATE());

-- Time-Based Analysis --
-- Daily temperature trends for a location
SELECT 
    CAST(ObservationTime AS DATE) AS ObservationDate,
    AVG(Temperature) AS AvgTemperature,
    MAX(Temperature) AS MaxTemperature,
    MIN(Temperature) AS MinTemperature
FROM CurrentWeather
WHERE LocationID = 1277333
GROUP BY CAST(ObservationTime AS DATE)
ORDER BY ObservationDate DESC;

-- Hourly weather patterns
SELECT 
    DATEPART(HOUR, ObservationTime) AS HourOfDay,
    AVG(Temperature) AS AvgTemp,
    AVG(Humidity) AS AvgHumidity,
    COUNT(*) AS Observations
FROM CurrentWeather
WHERE LocationID = 1277333
GROUP BY DATEPART(HOUR, ObservationTime)
ORDER BY HourOfDay;

-- Weather condition frequency
SELECT 
    w.MainCategory, w.Description,
    COUNT(*) AS Occurrences,
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM CurrentWeather WHERE LocationID = 1277333) AS Percentage
FROM CurrentWeather c
JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
WHERE LocationID = 1277333
GROUP BY w.MainCategory, w.Description
ORDER BY Occurrences DESC;

-- Wind rose analysis
SELECT 
    CASE 
        WHEN WindDirection BETWEEN 0 AND 22.5 OR WindDirection > 337.5 THEN 'N'
        WHEN WindDirection BETWEEN 22.6 AND 67.5 THEN 'NE'
        WHEN WindDirection BETWEEN 67.6 AND 112.5 THEN 'E'
        WHEN WindDirection BETWEEN 112.6 AND 157.5 THEN 'SE'
        WHEN WindDirection BETWEEN 157.6 AND 202.5 THEN 'S'
        WHEN WindDirection BETWEEN 202.6 AND 247.5 THEN 'SW'
        WHEN WindDirection BETWEEN 247.6 AND 292.5 THEN 'W'
        WHEN WindDirection BETWEEN 292.6 AND 337.5 THEN 'NW'
        ELSE 'UNKNOWN'
    END AS WindDirectionCardinal,
    AVG(WindSpeed) AS AvgWindSpeed,
    COUNT(*) AS Frequency
FROM CurrentWeather
WHERE LocationID = 1277333
GROUP BY CASE 
    WHEN WindDirection BETWEEN 0 AND 22.5 OR WindDirection > 337.5 THEN 'N'
    WHEN WindDirection BETWEEN 22.6 AND 67.5 THEN 'NE'
    WHEN WindDirection BETWEEN 67.6 AND 112.5 THEN 'E'
    WHEN WindDirection BETWEEN 112.6 AND 157.5 THEN 'SE'
    WHEN WindDirection BETWEEN 157.6 AND 202.5 THEN 'S'
    WHEN WindDirection BETWEEN 202.6 AND 247.5 THEN 'SW'
    WHEN WindDirection BETWEEN 247.6 AND 292.5 THEN 'W'
    WHEN WindDirection BETWEEN 292.6 AND 337.5 THEN 'NW'
    ELSE 'UNKNOWN'
END
ORDER BY Frequency DESC;

-- Find days with extreme weather conditions
SELECT 
    CAST(ObservationTime AS DATE) AS WeatherDate,
    MAX(Temperature) AS MaxTemp,
    MIN(Temperature) AS MinTemp,
    MAX(WindSpeed) AS MaxWindSpeed,
    MAX(Humidity) AS MaxHumidity,
    MIN(Humidity) AS MinHumidity
FROM CurrentWeather
WHERE LocationID = 1277333
GROUP BY CAST(ObservationTime AS DATE)
ORDER BY MaxTemp DESC;

-- Analyze by month
SELECT 
    DATEPART(MONTH, ObservationTime) AS MonthNumber,
    DATENAME(MONTH, ObservationTime) AS MonthName,
    AVG(Temperature) AS AvgTemp,
    AVG(Humidity) AS AvgHumidity,
    SUM(CASE WHEN w.MainCategory = 'Rain' THEN 1 ELSE 0 END) AS RainyDays
FROM CurrentWeather c
JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
WHERE LocationID = 1277333
GROUP BY DATEPART(MONTH, ObservationTime), DATENAME(MONTH, ObservationTime)
ORDER BY MonthNumber;

-- Find correlations between weather factors
SELECT 
    w.MainCategory,
    AVG(c.Temperature) AS AvgTemp,
    AVG(c.Humidity) AS AvgHumidity,
    AVG(c.WindSpeed) AS AvgWindSpeed,
    AVG(c.Pressure) AS AvgPressure
FROM CurrentWeather c
JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
WHERE LocationID = 1277333
GROUP BY w.MainCategory
ORDER BY AvgTemp DESC;

-- Hot City Per Country 
SELECT 
    l.CountryCode AS Country, 
    l.CityName, 
    MAX(c.Temperature) as MaxTemp
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE c.ObservationTime = (SELECT MAX(ObservationTime) FROM CurrentWeather)
GROUP BY l.CountryCode, l.CityName
HAVING MAX(c.Temperature) = (
    SELECT MAX(Temperature)
    FROM CurrentWeather c2
    JOIN Locations l2 ON c2.LocationID = l2.LocationID
    WHERE c2.ObservationTime = (SELECT MAX(ObservationTime) FROM CurrentWeather)
    AND l2.CountryCode = l.CountryCode
);

-- 7-Day Moving Average of Temperature
SELECT 
    l.CityName,
    AVG(c.Temperature) AS AvgTemp7Days
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE c.ObservationTime IN (
    SELECT TOP 7 c2.ObservationTime
    FROM CurrentWeather c2
    WHERE c2.LocationID = c.LocationID
    ORDER BY c2.ObservationTime DESC
)
GROUP BY l.CityName
ORDER BY l.CityName;

-- Temperature Difference Over Time
SELECT 
    l.CityName,
    MIN(c.Temperature) AS FirstTemp,
    MIN(c.ObservationTime) AS FirstDate,
    MAX(c.Temperature) AS LastTemp,
    MAX(c.ObservationTime) AS LastDate,
    (MAX(c.Temperature) - MIN(c.Temperature)) AS TemperatureChange
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
GROUP BY l.CityName
ORDER BY l.CityName;

-- Days with Above-Average Temperature
SELECT 
    l.CityName,
    CAST(c.ObservationTime AS DATE) AS Date,
    AVG(c.Temperature) AS DailyAvgTemp,
    (SELECT AVG(Temperature) FROM CurrentWeather WHERE LocationID = c.LocationID) AS OverallAvgTemp,
    (AVG(c.Temperature) - (SELECT AVG(Temperature) FROM CurrentWeather WHERE LocationID = c.LocationID)) AS DegreesAboveAverage
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
GROUP BY l.CityName, CAST(c.ObservationTime AS DATE), c.LocationID
HAVING AVG(c.Temperature) > (SELECT AVG(Temperature) FROM CurrentWeather WHERE LocationID = c.LocationID)
ORDER BY l.CityName, Date;

-- Second Coldest Day Per City
WITH RankedColdDays AS (
    SELECT 
        l.CityName, 
        CAST(c.ObservationTime AS DATE) AS Date, 
        AVG(c.Temperature) AS AvgTemp, 
        ROW_NUMBER() OVER (PARTITION BY c.LocationID ORDER BY AVG(c.Temperature), CAST(c.ObservationTime AS DATE)) AS ColdRow
    FROM CurrentWeather c
    JOIN Locations l ON c.LocationID = l.LocationID
    GROUP BY l.CityName, CAST(c.ObservationTime AS DATE), c.LocationID
)
SELECT CityName, Date, AvgTemp
FROM RankedColdDays
WHERE ColdRow = 2
ORDER BY CityName;

-- Max Temperature by Country Using CTE
WITH CountryMaxTemps AS (
    SELECT l.CountryCode, MAX(c.Temperature) AS MaxTemperature
    FROM CurrentWeather c
    JOIN Locations l ON c.LocationID = l.LocationID
    GROUP BY l.CountryCode
)
SELECT CountryCode AS Country, MaxTemperature
FROM CountryMaxTemps
ORDER BY MaxTemperature DESC;

-- Weather Change Alert: Sudden Drop
WITH DailyTemps AS (
    SELECT 
        LocationID,
        CAST(ObservationTime AS DATE) AS Date,
        AVG(Temperature) AS AvgTemp
    FROM CurrentWeather
    GROUP BY LocationID, CAST(ObservationTime AS DATE)
)
SELECT 
    l.CityName,
    t1.Date AS 'Previous Date',
    t1.AvgTemp AS 'Previous Temp',
    t2.Date AS 'Current Date',
    t2.AvgTemp AS 'Current Temp',
    (t2.AvgTemp - t1.AvgTemp) AS 'Temp Change'
FROM DailyTemps t1
JOIN DailyTemps t2 ON 
    t1.LocationID = t2.LocationID AND
    t2.Date = DATEADD(day, 1, t1.Date)
JOIN Locations l ON t1.LocationID = l.LocationID
WHERE (t2.AvgTemp - t1.AvgTemp) <= -5
ORDER BY 'Temp Change' ASC;

-- Rank Cities by Temperature for a Given Date
DECLARE @TargetDate DATE = '2025-06-17';
SELECT l.CityName, AVG(c.Temperature) AS AvgTemp,
    RANK() OVER (ORDER BY AVG(c.Temperature) DESC) AS TemperatureRank
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE CAST(c.ObservationTime AS DATE) = @TargetDate
GROUP BY l.CityName
ORDER BY TemperatureRank;

-- Cross Join to Generate Forecast Combinations
WITH DateRange AS (
    SELECT DATEADD(day, number, CAST(GETDATE() AS DATE)) AS ForecastDate
    FROM master.dbo.spt_values
    WHERE type = 'P' 
    AND number BETWEEN 0 AND 6
)
SELECT l.LocationID, l.CityName, d.ForecastDate
FROM Locations l
CROSS JOIN DateRange d
ORDER BY l.CityName, d.ForecastDate;

-- Hottest Day by City
WITH DailyMaxTemps AS (
    SELECT 
        LocationID,
        CAST(ObservationTime AS DATE) AS Date,
        MAX(Temperature) AS MaxTemp
    FROM CurrentWeather
    GROUP BY LocationID, CAST(ObservationTime AS DATE)
)
SELECT 
    l.CityName,
    d.MaxTemp AS HottestTemperature,
    d.Date AS RecordDate
FROM DailyMaxTemps d
JOIN Locations l ON d.LocationID = l.LocationID
WHERE d.MaxTemp = (
    SELECT MAX(MaxTemp)
    FROM DailyMaxTemps d2
    WHERE d2.LocationID = d.LocationID
)
ORDER BY l.CityName;

-- Average Weekly Temperature
SELECT l.CityName, 
    DATEPART(year, c.ObservationTime) AS Year,
    DATEPART(week, c.ObservationTime) AS WeekNumber,
    AVG(c.Temperature) AS AvgWeeklyTemp
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
GROUP BY l.CityName, DATEPART(year, c.ObservationTime), DATEPART(week, c.ObservationTime)
ORDER BY l.CityName, Year, WeekNumber;

-- Weather Trends by Country
SELECT l.CountryCode AS Country,
    MONTH(c.ObservationTime) AS MonthNumber,
    DATENAME(month, c.ObservationTime) AS MonthName,
    AVG(c.Temperature) AS AvgTemperature,
    COUNT(*) AS RecordCount
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
GROUP BY l.CountryCode, MONTH(c.ObservationTime), DATENAME(month, c.ObservationTime)
ORDER BY Country, MonthNumber;

-- INNER JOIN: Current weather with location details
SELECT l.CityName, l.CountryCode, c.Temperature, w.Description
FROM CurrentWeather c
INNER JOIN Locations l ON c.LocationID = l.LocationID
INNER JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID;

-- LEFT JOIN: All locations with their latest weather (if available)
SELECT l.CityName, l.CountryCode, c.Temperature, c.ObservationTime
FROM Locations l
LEFT JOIN (
    SELECT LocationID, Temperature, ObservationTime,
           ROW_NUMBER() OVER (PARTITION BY LocationID ORDER BY ObservationTime DESC) AS rn
    FROM CurrentWeather
) c ON l.LocationID = c.LocationID AND c.rn = 1;

-- RIGHT JOIN: All weather conditions with current weather instances (if any)
SELECT w.Description, COUNT(c.WeatherID) AS WeatherCount
FROM CurrentWeather c
RIGHT JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
GROUP BY w.Description
ORDER BY WeatherCount DESC;

-- FULL OUTER JOIN: All locations and all weather conditions with matches
SELECT l.CityName, w.Description, c.ObservationTime
FROM Locations l
FULL OUTER JOIN CurrentWeather c ON l.LocationID = c.LocationID
FULL OUTER JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID;

-- CROSS JOIN: All possible location and weather condition combinations
SELECT l.CityName, w.Description
FROM Locations l
CROSS JOIN WeatherConditions w;

-- Single-value subquery: Cities with above-average temperatures
SELECT l.CityName, c.Temperature
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE c.Temperature > (SELECT AVG(Temperature) FROM CurrentWeather);

-- Multi-value subquery: Cities that have never had clear skies
SELECT l.CityName
FROM Locations l
WHERE l.LocationID NOT IN (
    SELECT DISTINCT LocationID 
    FROM CurrentWeather 
    WHERE WeatherConditionID = (SELECT ConditionID FROM WeatherConditions WHERE MainCategory = 'Clear')
);

-- Correlated subquery: Latest observation for each city
SELECT l.CityName, c.Temperature, c.ObservationTime
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
WHERE c.ObservationTime = (
    SELECT MAX(ObservationTime) 
    FROM CurrentWeather 
    WHERE LocationID = c.LocationID
);

-- SP to get weather summary for a city
CREATE OR ALTER PROCEDURE sp_GetCityWeatherSummary
    @CityName NVARCHAR(100),
    @DaysBack INT = 7
AS
BEGIN
    -- Basic summary
    SELECT 
        l.CityName,
        l.CountryCode,
        COUNT(c.WeatherID) AS Observations,
        AVG(c.Temperature) AS AvgTemperature,
        MAX(c.Temperature) AS MaxTemperature,
        MIN(c.Temperature) AS MinTemperature
    FROM Locations l
    JOIN CurrentWeather c ON l.LocationID = c.LocationID
    WHERE l.CityName = @CityName
    AND c.ObservationTime >= DATEADD(DAY, -@DaysBack, GETDATE())
    GROUP BY l.CityName, l.CountryCode;
    
    SELECT DISTINCT w.Description
    FROM Locations l
    JOIN CurrentWeather c ON l.LocationID = c.LocationID
    JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
    WHERE l.CityName = @CityName
    AND c.ObservationTime >= DATEADD(DAY, -@DaysBack, GETDATE());
END;
GO

EXEC sp_GetCityWeatherSummary 'Bengaluru';
EXEC sp_GetCityWeatherSummary 'Bengaluru', 14;


-- SP to update weather data with validation
CREATE OR ALTER PROCEDURE sp_UpdateWeatherData
    @LocationID INT,
    @Temperature DECIMAL(5,2),
    @Humidity INT,
    @WindSpeed DECIMAL(6,2),
    @ConditionID INT,
    @FeelsLike DECIMAL(5,2) = NULL  -- New parameter with NULL default
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        
        -- Validate parameters
        IF NOT EXISTS (SELECT 1 FROM Locations WHERE LocationID = @LocationID)
            THROW 50001, 'Invalid LocationID', 1;
            
        IF @Temperature < -50 OR @Temperature > 60
            THROW 50002, 'Temperature out of valid range (-50 to 60)', 1;
            
        IF @Humidity < 0 OR @Humidity > 100
            THROW 50003, 'Humidity must be between 0 and 100', 1;
            
        IF NOT EXISTS (SELECT 1 FROM WeatherConditions WHERE ConditionID = @ConditionID)
            THROW 50004, 'Invalid ConditionID', 1;
        
        -- Calculate FeelsLike if not provided
        IF @FeelsLike IS NULL
        BEGIN
            -- Simple approximation if not provided
            SET @FeelsLike = @Temperature + 
                CASE 
                    WHEN @Humidity > 80 THEN 2.0
                    WHEN @Humidity > 60 THEN 1.5
                    WHEN @Humidity > 40 THEN 1.0
                    ELSE 0.5
                END +
                CASE 
                    WHEN @WindSpeed > 15 THEN -1.5
                    WHEN @WindSpeed > 10 THEN -1.0
                    WHEN @WindSpeed > 5 THEN -0.5
                    ELSE 0
                END;
        END
        
        -- Insert new weather record
        INSERT INTO CurrentWeather (
            LocationID, ObservationTime, Temperature, FeelsLike,
            Humidity, WindSpeed, WeatherConditionID
        )
        VALUES (
            @LocationID, GETDATE(), @Temperature, @FeelsLike,
            @Humidity, @WindSpeed, @ConditionID
        );
        
        -- Update location's last updated time
        UPDATE Locations
        SET LastUpdated = GETDATE()
        WHERE LocationID = @LocationID;
        
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- EXEC sp_UpdateWeatherData @LocationID = 1277333, @Temperature = 28.7, @FeelsLike = 30.4, @Humidity = 63, @WindSpeed = 12.0, @ConditionID = 804;


-- Scalar function to calculate heat index
CREATE OR ALTER FUNCTION dbo.CalculateHeatIndex(
    @TempC DECIMAL(5,2),
    @Humidity INT
)
RETURNS DECIMAL(5,2)
AS
BEGIN
    -- Convert to Fahrenheit for calculation
    DECLARE @TempF DECIMAL(5,2) = (@TempC * 9/5) + 32;
    DECLARE @HeatIndexF DECIMAL(5,2);
    
    -- Simplified heat index calculation
    IF @TempF >= 80 AND @Humidity >= 40
        SET @HeatIndexF = -42.379 + 2.04901523*@TempF + 10.14333127*@Humidity
                        - 0.22475541*@TempF*@Humidity - 6.83783*POWER(10,-3)*@TempF*@TempF
                        - 5.481717*POWER(10,-2)*@Humidity*@Humidity
                        + 1.22874*POWER(10,-3)*@TempF*@TempF*@Humidity
                        + 8.5282*POWER(10,-4)*@TempF*@Humidity*@Humidity
                        - 1.99*POWER(10,-6)*@TempF*@TempF*@Humidity*@Humidity;
    ELSE
        SET @HeatIndexF = @TempF;
    
    -- Convert back to Celsius
    RETURN (@HeatIndexF - 32) * 5/9;
END;
GO

-- Table-valued function to get weather history
CREATE FUNCTION dbo.GetWeatherHistory(
    @CityName NVARCHAR(100),
    @StartDate DATETIME,
    @EndDate DATETIME
)
RETURNS TABLE
AS
RETURN (
    SELECT 
        l.CityName,
        CAST(c.ObservationTime AS DATE) AS ObservationDate,
        AVG(c.Temperature) AS AvgTemperature,
        MAX(c.Temperature) AS MaxTemperature,
        MIN(c.Temperature) AS MinTemperature,
        STRING_AGG(w.Description, ', ') AS WeatherConditions
    FROM CurrentWeather c
    JOIN Locations l ON c.LocationID = l.LocationID
    JOIN WeatherConditions w ON c.WeatherConditionID = w.ConditionID
    WHERE l.CityName = @CityName
    AND c.ObservationTime BETWEEN @StartDate AND @EndDate
    GROUP BY l.CityName, CAST(c.ObservationTime AS DATE)
);
GO

-- Usage examples
SELECT dbo.CalculateHeatIndex(30, 65) AS HeatIndex;

SELECT * FROM dbo.GetWeatherHistory('Bengaluru', '2025-06-10', '2025-06-17');

-- Trigger to maintain weather history
CREATE OR ALTER TRIGGER tr_CurrentWeather_Archive
ON CurrentWeather
AFTER DELETE
AS
BEGIN
    INSERT INTO WeatherHistory (
        WeatherID, LocationID, ObservationTime, Temperature, 
        Humidity, WindSpeed, WeatherConditionID, ArchivedDate
    )
    SELECT 
        d.WeatherID, d.LocationID, d.ObservationTime, d.Temperature,
        d.Humidity, d.WindSpeed, d.WeatherConditionID, GETDATE()
    FROM deleted d;
END;
GO

-- Trigger to validate weather data before insertion
CREATE OR ALTER TRIGGER tr_CurrentWeather_Validate
ON CurrentWeather
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Only insert valid records
    INSERT INTO CurrentWeather (
        LocationID, ObservationTime, Temperature, FeelsLike,
        Pressure, Humidity, WindSpeed, WindDirection, WeatherConditionID
    )
    SELECT 
        i.LocationID, i.ObservationTime, i.Temperature, i.FeelsLike,
        i.Pressure, i.Humidity, i.WindSpeed, i.WindDirection, i.WeatherConditionID
    FROM inserted i
    JOIN Locations l ON i.LocationID = l.LocationID
    JOIN WeatherConditions w ON i.WeatherConditionID = w.ConditionID
    WHERE 
        i.Temperature BETWEEN -50 AND 60 AND
        i.Humidity BETWEEN 0 AND 100 AND
        i.WindSpeed >= 0;
    
    -- Log invalid records
    INSERT INTO InvalidWeatherAttempts (
        AttemptTime, LocationID, ObservationTime, Temperature, 
        Humidity, WindSpeed, WeatherConditionID, ErrorMessage
    )
    SELECT 
        GETDATE(), i.LocationID, i.ObservationTime, i.Temperature,
        i.Humidity, i.WindSpeed, i.WeatherConditionID,
        CASE 
            WHEN l.LocationID IS NULL THEN 'Invalid LocationID'
            WHEN w.ConditionID IS NULL THEN 'Invalid WeatherConditionID'
            WHEN i.Temperature < -50 OR i.Temperature > 60 THEN 'Temperature out of range'
            WHEN i.Humidity < 0 OR i.Humidity > 100 THEN 'Humidity out of range'
            WHEN i.WindSpeed < 0 THEN 'Negative wind speed'
            ELSE 'Unknown error'
        END
    FROM inserted i
    LEFT JOIN Locations l ON i.LocationID = l.LocationID
    LEFT JOIN WeatherConditions w ON i.WeatherConditionID = w.ConditionID
    WHERE 
        l.LocationID IS NULL OR
        w.ConditionID IS NULL OR
        i.Temperature < -50 OR i.Temperature > 60 OR
        i.Humidity < 0 OR i.Humidity > 100 OR
        i.WindSpeed < 0;
END;
GO

-- Running average of temperature
SELECT 
    l.CityName,
    c.ObservationTime,
    c.Temperature,
    AVG(c.Temperature) OVER (
        PARTITION BY c.LocationID 
        ORDER BY c.ObservationTime
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS MovingAvg3Hours
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
ORDER BY l.CityName, c.ObservationTime;

-- Rank cities by temperature each day
WITH DailyTemps AS (
    SELECT 
        l.CityName,
        CAST(c.ObservationTime AS DATE) AS ObservationDate,
        AVG(c.Temperature) AS AvgTemp
    FROM CurrentWeather c
    JOIN Locations l ON c.LocationID = l.LocationID
    GROUP BY l.CityName, CAST(c.ObservationTime AS DATE)
)
SELECT 
    CityName,
    ObservationDate,
    AvgTemp,
    RANK() OVER (PARTITION BY ObservationDate ORDER BY AvgTemp DESC) AS TempRank
FROM DailyTemps
ORDER BY ObservationDate, TempRank;

-- Compare each reading to the city's average
SELECT 
    l.CityName,
    c.ObservationTime,
    c.Temperature,
    AVG(c.Temperature) OVER (PARTITION BY c.LocationID) AS CityAvgTemp,
    c.Temperature - AVG(c.Temperature) OVER (PARTITION BY c.LocationID) AS DiffFromAvg
FROM CurrentWeather c
JOIN Locations l ON c.LocationID = l.LocationID
ORDER BY l.CityName, c.ObservationTime;
