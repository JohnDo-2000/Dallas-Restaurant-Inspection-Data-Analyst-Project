SELECT * FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
--------------------------------------------------------------------------------------------------------------------------

--Total Inspection and Complaint Percentage
SELECT COUNT(*) AS Total_Inspections, SUM(CASE WHEN Inspection_Type = 'Complaint' THEN 1 ELSE 0 END) AS Total_Complaint,
       CAST(100 * SUM(CASE WHEN Inspection_Type = 'Complaint' THEN 1.0 ELSE 0.0 END)/COUNT(*) AS DECIMAL(5,2))  AS Complaint_Percentage
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]

--------------------------------------------------------------------------------------------------------------------------

--Zip Code with Lowest average inspection score

SELECT Zip_Code, AVG(Inspection_Score) AS Avg_Score
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
GROUP BY Zip_Code
ORDER BY Avg_Score


--------------------------------------------------------------------------------------------------------------------------

--Top Restaurent with lowest average inspection score

SELECT Restaurant_Name, Street_Address, Zip_Code, AVG(Inspection_Score) AS Avg_Score
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
GROUP BY Restaurant_Name, Street_Address, Zip_Code
ORDER BY Avg_Score

--------------------------------------------------------------------------------------------------------------------------

--Top 5 most common violations

WITH ViolationCTE AS 
(SELECT
    Restaurant_Name,
    Inspection_Type,
    Inspection_Score,
    Street_Address,
    v.Violation_Description,
    v.Violation_Points,
    DateConverted
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
CROSS APPLY (VALUES
    (Violation_Description_1,  Violation_Points_1),
    (Violation_Description_2,  Violation_Points_2),
    (Violation_Description_3,  Violation_Points_3),
    (Violation_Description_4,  Violation_Points_4),
    (Violation_Description_5,  Violation_Points_5),
    (Violation_Description_6,  Violation_Points_6),
    (Violation_Description_7,  Violation_Points_7),
    (Violation_Description_8,  Violation_Points_8),
    (Violation_Description_9,  Violation_Points_9),
    (Violation_Description_10, Violation_Points_10),
    (Violation_Description_11, Violation_Points_11),
    (Violation_Description_12, Violation_Points_12),
    (Violation_Description_13, Violation_Points_13),
    (Violation_Description_14, Violation_Points_14),
    (Violation_Description_15, Violation_Points_15),
    (Violation_Description_16, Violation_Points_16),
    (Violation_Description_17, Violation_Points_17),
    (Violation_Description_18, Violation_Points_18),
    (Violation_Description_19, Violation_Points_19),
    (Violation_Description_20, Violation_Points_20),
    (Violation_Description_21, Violation_Points_21),
    (Violation_Description_22, Violation_Points_22),
    (Violation_Description_23, Violation_Points_23),
    (Violation_Description_24, Violation_Points_24),
    (Violation_Description_25, Violation_Points_25)
) AS v(Violation_Description, Violation_Points)
WHERE v.Violation_Description IS NOT NULL)
SELECT TOP 5 Violation_Description, COUNT(*) AS Count_Violations
FROM ViolationCTE AS Violations
GROUP BY Violation_Description
ORDER BY Count_Violations DESC;


--------------------------------------------------------------------------------------------------------------------------

-- Total violations over the months

WITH ViolationCTE AS 
(SELECT
    Restaurant_Name,
    Inspection_Type,
    Inspection_Score,
    Street_Address,
    v.Violation_Description,
    v.Violation_Points,
    DateConverted
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
CROSS APPLY (VALUES
    (Violation_Description_1,  Violation_Points_1),
    (Violation_Description_2,  Violation_Points_2),
    (Violation_Description_3,  Violation_Points_3),
    (Violation_Description_4,  Violation_Points_4),
    (Violation_Description_5,  Violation_Points_5),
    (Violation_Description_6,  Violation_Points_6),
    (Violation_Description_7,  Violation_Points_7),
    (Violation_Description_8,  Violation_Points_8),
    (Violation_Description_9,  Violation_Points_9),
    (Violation_Description_10, Violation_Points_10),
    (Violation_Description_11, Violation_Points_11),
    (Violation_Description_12, Violation_Points_12),
    (Violation_Description_13, Violation_Points_13),
    (Violation_Description_14, Violation_Points_14),
    (Violation_Description_15, Violation_Points_15),
    (Violation_Description_16, Violation_Points_16),
    (Violation_Description_17, Violation_Points_17),
    (Violation_Description_18, Violation_Points_18),
    (Violation_Description_19, Violation_Points_19),
    (Violation_Description_20, Violation_Points_20),
    (Violation_Description_21, Violation_Points_21),
    (Violation_Description_22, Violation_Points_22),
    (Violation_Description_23, Violation_Points_23),
    (Violation_Description_24, Violation_Points_24),
    (Violation_Description_25, Violation_Points_25)
) AS v(Violation_Description, Violation_Points)
WHERE v.Violation_Description IS NOT NULL)
SELECT LEFT(DateConverted,7) AS MonthYear, COUNT(*) AS Total_Violation 
FROM ViolationCTE
GROUP BY LEFT(DateConverted,7)
ORDER BY MonthYear 

--------------------------------------------------------------------------------------------------------------------------

--Create View

CREATE VIEW Total_Inspection_and_Complaint AS 
SELECT COUNT(*) AS Total_Inspections, SUM(CASE WHEN Inspection_Type = 'Complaint' THEN 1 ELSE 0 END) AS Total_Complaint,
       CAST(100 * SUM(CASE WHEN Inspection_Type = 'Complaint' THEN 1.0 ELSE 0.0 END)/COUNT(*) AS DECIMAL(5,2))  AS Complaint_Percentage
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]