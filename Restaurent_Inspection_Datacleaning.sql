-- Standardize Inspect_date, Zip_Code


ALTER TABLE [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
ADD DateConverted Date 

UPDATE [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
SET DateConverted = CONVERT(Date,Inspection_Date);

UPDATE [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
SET Zip_Code = LEFT(Zip_Code, 5);
--------------------------------------------------------------------------------------------------------------------------

-- REMOVE WRONG ZIP_CODE 
DELETE
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
WHERE Zip_Code NOT LIKE '7%'

--------------------------------------------------------------------------------------------------------------------------

-- REMOVE DUPLICATES

WITH RowNumCTE AS(
SELECT *,
	ROW_NUMBER() OVER(
	PARTITION BY Restaurant_Name,
				 Inspection_Type,
				 Inspection_Date,
				 Inspection_Score,
				 Violation_Description_1
				 ORDER BY 
					Restaurant_Name
					) row_num
					
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
)
DELETE
FROM RowNumCTE
WHERE row_num > 1

--------------------------------------------------------------------------------------------------------------------------

-- DELETE UNUSED COLUMNS

ALTER TABLE [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]
DROP COLUMN Inspection_Date,Inspection_Month,Inspection_Year

SELECT *
FROM [Restaurant_and_Food_Establishment_Inspections_(10_2016 to_1_2024)]



