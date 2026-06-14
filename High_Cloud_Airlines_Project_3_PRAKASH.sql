-- CREATE  DATABASE High_cloud_airlines_project;

USE high_cloud_airlines_project3;

-- COUNT TOTAL RECORDS in airlines table:
select count(*) from airlines;

USE high_cloud_airlines_project3;

-- Check Missing/Null Values (Pehle Pata Karein Ki Kitne Nulls Hain)
-- Espically for# Transported Passengers, aur # Available Seats field/column ke liye-
USE high_cloud_airlines_project3;

SELECT 
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN `Day Type` IS NULL OR `Day Type` = '' THEN 1 ELSE 0 END) AS Blank_Day_Types,
    SUM(CASE WHEN `# Transported Passengers` IS NULL THEN 1 ELSE 0 END) AS Null_Passengers,
    SUM(CASE WHEN `# Available Seats` IS NULL THEN 1 ELSE 0 END) AS Null_Seats
FROM 
    airlines;
    
  -- Remove/Filter Out Blank and Null Values (Output Sahi Laane Ke Liye) for KPI6 WEEKDAY VS WEEKEND
  USE high_cloud_airlines_project3;

SELECT 
    `Day Type` AS Day_Type, 
    CONCAT(ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2), '%') AS Percentage_of_Days
FROM 
    airlines
WHERE 
    `Day Type` IS NOT NULL 
    AND `Day Type` != '' 
    AND `# Available Seats` IS NOT NULL
    AND `# Transported Passengers` IS NOT NULL
GROUP BY 
    `Day Type`;
    
-- Remove Duplicate Rows (Data Clean Up)-
SELECT DISTINCT * FROM airlines;

-- 1. Transported Passengers column se comma aur space hatayein
UPDATE `airlines` 
SET `#Transported Passengers` = REPLACE(REPLACE(`#Transported Passengers`, ',', ''), ' ', '');

-- 2. Available Seats column se comma aur space hatana:
UPDATE `airlines` 
SET `Available Seats` = REPLACE(REPLACE(`Available Seats`, ',', ''), ' ', '');


-- KPI:2-Find the load Factor percentage on a yearly, Quarterly, Monthly basis (Transported passengers / Available seats
-- KPI 2: Yearly, Quarterly, and Monthly Load Factor Trend

SELECT 
    `Year` AS Business_Year,
    `Quarter` AS Business_Quarter,
    `Monthfullname` AS Business_Month,
    ROUND(AVG(`%Carrier Group ID`), 2) AS `Avg_Load_Factor`
FROM 
    `airlines`
GROUP BY 
    `Year`, 
    `Quarter`, 
    `Monthfullname`
ORDER BY 
    `Year` ASC,
    FIELD(`Monthfullname`, 'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December');
    
    -- KPI2- USE high_cloud_airlines_project3;

USE high_cloud_airlines_project3;

SELECT 
    `Year` AS Year,
    `Quarter` AS Quarter,
    `Monthfullname` AS Month_Name,
    ROUND((SUM(`# Transported Passengers`) / SUM(`# Available Seats`)) * 100, 2) AS Load_Factor_Percentage
FROM 
    airlines
GROUP BY 
    `Year`, `Quarter`, `Monthfullname` WITH ROLLUP;
    -- ----------------------------------------------------------------------
   USE high_cloud_airlines_project3;

SELECT 
    `Year` AS Year,
    `Quarter` AS Quarter,
    `Monthno` AS Month_Number,
    ROUND((SUM(`# Transported Passengers`) / SUM(`# Available Seats`)) * 100, 2) AS Load_Factor_Percentage
FROM 
   airlines
GROUP BY 
    `Year`, `Quarter`, `Monthno` WITH ROLLUP; 
    ---------------------------------------------------------------
   USE high_cloud_airlines_project3;

SELECT 
    IFNULL(CAST(`Year` AS CHAR), 'Grand Total') AS Year,
    IFNULL(`Quarter`, 'Total') AS Quarter,
    IFNULL(`Monthno`, 'Total') AS Month_Number,
    ROUND((SUM(`# Transported Passengers`) / SUM(`# Available Seats`)) * 100, 2) AS Load_Factor_Percentage
FROM 
   airlines
GROUP BY 
    `Year`, `Quarter`, `Monthno` WITH ROLLUP;
    -------------------------------------------

DESCRIBE airlines;
    
    
    
    -- KPI3:Find the load Factor percentage on a Carrier Name basis (Transported passengers / Available seats)-
    -- KPI 3: Load Factor Percentage by Carrier Name

SELECT 
    `Carrier Name` AS Carrier_Name,
    ROUND((SUM(`# Transported Passengers`) / SUM(`# Available Seats`)) * 100, 2) AS `Avg_Load_Factor`
FROM 
    `airlines`
GROUP BY 
    1
ORDER BY 
    2 DESC;


-- KPI 4: Identify Top 10 Carrier Names based on passengers preference-
-- KPI 4: Top 10 Carriers Based on Passenger Preference

USE high_cloud_airlines_project3;

-- KPI 4: Exact Passenger Count Match with Excel Pivot
SELECT 
    `Carrier Name` AS Carrier_Name,
    SUM(CAST(REPLACE(`# Transported Passengers`, ',', '') AS UNSIGNED)) AS Total_Passengers
FROM 
    `airlines`
GROUP BY 
    `Carrier Name`
ORDER BY 
    Total_Passengers DESC
LIMIT 10;

--   KPI4 AGAIN-
SELECT
    `Carrier Name`,
    
    SUM(`# Transported Passengers`) AS Total_Passengers

FROM airlines

GROUP BY `Carrier Name`

ORDER BY Total_Passengers DESC

LIMIT 10;
-----------------------------------------------------

-- KPI4
USE high_cloud_airlines_project3;

SELECT 
    `Carrier Name` AS Airline_Name,

    SUM(
        CAST(
            REPLACE(`# Transported Passengers`, ',', '')
            AS UNSIGNED
        )
    ) AS Total_Passengers

FROM airlines

GROUP BY `Carrier Name`

ORDER BY Total_Passengers DESC

LIMIT 10;
   
   -- KPI4:
   SELECT
    `Carrier Name`,
    
    SUM(`# Transported Passengers`) AS Total_Passengers

FROM airlines

GROUP BY `Carrier Name`

ORDER BY Total_Passengers DESC

LIMIT 10;

USE high_cloud_airlines_project3;


USE high_cloud_airlines_project3;

SELECT `# Transported Passengers`
FROM airlines


-- KPI 5: Top 10 Routes based on Number of Flights-
SELECT 
    `From - To City` AS Flight_Route,
    COUNT(*) AS Total_Flights
FROM 
    `airlines`
GROUP BY 
    `From - To City`
ORDER BY 
    Total_Flights DESC
LIMIT 10;


USE high_cloud_airlines_project3;

-- KPI 6: Load Factor Occupied on Weekend vs Weekdays

    
    
    -- KPI 7: Number of Flights Based on Distance Group
SELECT 
    `%Distance Group ID` AS Distance_Group,
     COUNT(`%Distance Group ID`) AS Number_of_Flights
FROM 
    `airlines`
GROUP BY 
    `%Distance Group ID`
ORDER BY 
    `%Distance Group ID` ASC;

DESC airlines;

-- KPI7
select '%Distance Group ID' , COUNT(*) AS NumberOfFlights
FROM airlines
GROUP BY '%Distance Group ID'
ORDER BY '%Distance Group ID'DESC;

-- KPI6 AGAIN-Weekday vs Week


	

SELECT

    CASE
        WHEN DAYOFWEEK(`Monthfullname`) IN (1,7)
        THEN 'weekend'

        ELSE 'weekday'
    END AS Day_Type,

    CONCAT(
        ROUND(
            COUNT(*) * 100 / SUM(COUNT(*)) OVER (),
            2
        ),
        '%'
    ) AS Percentage_of_Days

FROM airlines

GROUP BY
    CASE
        WHEN DAYOFWEEK(`Monthfullname`) IN (1,7)
        THEN 'weekend'

        ELSE 'weekday'
    END;
    
        SELECT `Day Type` AS Day_Type, concat(round(COUNT(*) * 100 / sum(COUNT(*)) OVER (),2),'%') AS Percentage_of_Days
FROM airlines
GROUP BY `Day Type`;
    


USE high_cloud_airlines_project3;


    
USE high_cloud_airlines_project3;



SELECT 
    -- Agar MySQL me import karte waqt % lag gaya ho toh `%Day Type` use karein, nahi toh simple `Day Type`
    `Day Type` AS Day_Type,
    ROUND((SUM(`# Transported Passengers`) / NULLIF(SUM(`# Available Seats`), 0)) * 100, 2) AS Load_Factor_Percentage
FROM 
    airlines
GROUP BY 
    `Day Type`;

USE high_cloud_airlines_project3;

SELECT 
    -- Aapke table ka Day Type column
    `Day Type` AS Day_Type,
    
    -- Load Factor Formula: (Passengers / Available Seats) * 100, aur peeche '%' lagaya
    CONCAT(
        ROUND((SUM(`# Transported Passengers`) / NULLIF(SUM(`# Available Seats`), 0)) * 100, 2), 
        '%'
    ) AS Load_Factor_Percentage
FROM 
    airlines
GROUP BY 
    `Day Type`;




USE high_cloud_airlines_project3;





USE high_cloud_airlines_project3;










USE high_cloud_airlines_project3;

SELECT `Day Type` AS Day_Type, concat(round(COUNT(*) * 100 / sum(COUNT(*)) OVER (),2),'%') AS Percentage_of_Days
FROM airlines
GROUP BY `Day Type`;

-- KPI6:Load Factor Occupied on Weekend vs Weekdays

SELECT
   CASE
        WHEN DAYOFWEEK(`Day Type`) >= 6 THEN 'weekend'
        ELSE 'weekday'
    END AS`Day Type`,

    CONCAT(
        ROUND(
            COUNT(*) * 100 / SUM(COUNT(*)) OVER (),
            2
        ),
        '%'
    ) AS Percentage_of_Days

FROM airlines

GROUP BY
    CASE
        WHEN DAYOFWEEK(`Day Type`) >= 6 THEN 'weekend'
        ELSE 'weekday'
    END;
    
    SELECT `Day Type` AS Day_Type, concat(round(COUNT(*) * 100 / sum(COUNT(*)) OVER (),2),'%') AS Percentage_of_Days
FROM airlines
GROUP BY `Day Type`;
----------------------------------------


SELECT COUNT(*) FROM airlines;