/**
SQL_Farmers_Insurance_Analysis_SHIVA ASHWARDH M





use ndap;


-- ----------------------------------------------------------------------------------------------
-- SECTION 1. 
-- SELECT Queries [5 Marks]

-- 	Q1.	Retrieve the names of all states (srcStateName) from the dataset.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- <write your answers in the empty spaces given, the length of solution queries (and the solution writing space) can vary>

SELECT 
-- distinct of the states to avoid repeatation
	DISTINCT srcStateName 
FROM 	
	farmersinsurancedata;


###

-- 	Q2.	Retrieve the total number of farmers covered (TotalFarmersCovered) 
-- 		and the sum insured (SumInsured) for each state (srcStateName), ordered by TotalFarmersCovered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
		srcStateName, 
		SUM(TotalFarmersCovered) AS Total_Farmers_covered, 
        SUM(SumInsured) AS Total_Sum_Insured
FROM 
	farmersinsurancedata
-- to group the data according to the distinct state    
GROUP BY 
	srcStateName
-- To make the data in the desending order
ORDER BY 
	Total_Farmers_Covered Desc;
    
-- ###

-- --------------------------------------------------------------------------------------
-- SECTION 2. 
-- Filtering Data (WHERE) [15 Marks]

-- 	Q3.	Retrieve all records where Year is '2020'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	*
FROM 
	farmersinsurancedata
-- Filtering the data based on year 2020
WHERE 
	srcYear = "2020";


-- ###

-- 	Q4.	Retrieve all rows where the TotalPopulationRural is greater than 1 million and the srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	*
FROM 
	farmersinsurancedata
-- Filtering the data based on Total Population in rural area of Himachal Pradesh
WHERE
	TotalPopulationRural > 100000 AND
	srcStateName = "HIMACHAL PRADESH";


-- ###

-- 	Q5.	Retrieve the srcStateName, srcDistrictName, and the sum of FarmersPremiumAmount for each district in the year 2018, 
-- 		and display the results ordered by FarmersPremiumAmount in ascending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcStateName,
    srcDistrictName,
    SUM(FarmersPremiumAmount) AS Farmers_Premium_Amount
FROM 
	farmersinsurancedata
-- Filtering data based on year 2018
WHERE 
	srcYear = 2018
-- Groping on state first then on Distric
GROUP BY
	srcStateName,
    srcDistrictName
-- ordering the data in Ascending order on farmers premium amount
Order BY
	Farmers_Premium_Amount;


-- ###

-- 	Q6.	Retrieve the total number of farmers covered (TotalFarmersCovered) and the sum of premiums (GrossPremiumAmountToBePaid) for each state (srcStateName) 
-- 		where the insured land area (InsuredLandArea) is greater than 5.0 and the Year is 2018.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcStateName,
-- Suming the values of total farmers covered
    SUM(TotalFarmersCovered) AS Total_Farmers_Covered,
-- Summing the values of Grosspremium Amount to be paid
    SUM(GrossPremiumAmountToBePaid) as Gross_Premium_Amount_To_Be_Paid
FROM
	farmersinsurancedata
-- Applying filter to the year 2018 and insured land area is greater than 5
WHERE 
	srcYear = 2018 AND
    InsuredLandArea > 5.0
-- Grouping the state name to support aggregations used above (sum)
GROUP BY
	srcStateName;
	  
-- ###
-- ------------------------------------------------------------------------------------------------

-- SECTION 3.
-- Aggregation (GROUP BY) [10 marks]

-- 	Q7. 	Calculate the average insured land area (InsuredLandArea) for each year (srcYear).
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcYear,
-- Calulating Average of Insured land Area
    AVG(InsuredLandArea) AS AVG_Insured_Land_Area
FROM
	farmersinsurancedata
-- Grouping according to Year
GROUP BY
	srcYear;



-- ###

-- 	Q8. 	Calculate the total number of farmers covered (TotalFarmersCovered) for each district (srcDistrictName) where Insurance units is greater than 0.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcDistrictName,
-- Sum of TotalFarmers covered
    SUM(TotalFarmersCovered) AS Total_Number_Of_Farmers_Covered
FROM
	farmersinsurancedata
-- applying filter on Unsurance Units
WHERE 
	InsuranceUnits > 0
-- Grouping the District Name to support aggregation
GROUP BY
	srcDistrictName;


-- ###

-- 	Q9.	For each state (srcStateName), calculate the total premium amounts (FarmersPremiumAmount, StatePremiumAmount, GOVPremiumAmount) 
-- 		and the total number of farmers covered (TotalFarmersCovered). Only include records where the sum insured (SumInsured) is greater than 500,000 (remember to check for scaling).
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Use of CTE

With
	premium_amounts AS
    (
    SELECT 
		srcStateName,
-- Summing the premium amounts for farmers, state, and GOV also for number of farmers covered
        SUM(FarmersPremiumAmount) AS Farmers_Premium_Amount, 
        SUM(StatePremiumAmount) AS State_Premium_Amount, 
        SUM(GOVPremiumAmount) AS GOV_Premium_Amount,
        SUM(TotalFarmersCovered) AS Total_Farmers_Covered
	FROM
		farmersinsurancedata
-- Applying fiter on sum Insured while scaling it by dividing 100000
	WHERE 
		SumInsured >500000/100000
-- Grouping state name
	GROUP BY
		srcStateName
    )
-- Quering to calculate Sum of Total Premium amount from the CTE created above
SELECT 
	srcStateName, 
-- Adding all the premium amount columns and creating one
    (Farmers_Premium_Amount + State_Premium_Amount + GOV_Premium_Amount) AS Total_Premium_Amounts,
    Total_Farmers_Covered
FROM
	premium_amounts;


-- ###

-- -------------------------------------------------------------------------------------------------
-- SECTION 4.
-- Sorting Data (ORDER BY) [10 Marks]

-- 	Q10.	Retrieve the top 5 districts (srcDistrictName) with the highest TotalPopulation in the year 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	*
FROM 
-- Subquery for creating a numbering in ascending order uising windows function
	(
	SELECT 
		srcDistrictName, 
		TotalPopulation, 
-- Windows function is used
		ROW_NUMBER() OVER (ORDER BY TotalPopulation) AS Population_Rank
	FROM 
		farmersinsurancedata
	WHERE
		srcYear = 2020
	ORDER BY TotalPopulation
    ) AS Pop_Rank
WHERE
	Population_Rank <6;




-- ###

-- 	Q11.	Retrieve the srcStateName, srcDistrictName, and SumInsured for the 10 districts with the lowest non-zero FarmersPremiumAmount, 
-- 		ordered by insured sum and then the FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcStateName,
    srcDistrictName,
    SumInsured,
    FarmersPremiumAmount
FROM 
	farmersinsurancedata
WHERE 
	FarmersPremiumAmount > 0
ORDER BY
	SumInsured,
    FarmersPremiumAmount
LIMIT 
	10;

    


###

-- 	Q12. 	Retrieve the top 3 states (srcStateName) along with the year (srcYear) where the ratio of insured farmers (TotalFarmersCovered) to the total population (TotalPopulation) is highest. 
-- 		Sort the results by the ratio in descending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT
	srcStateName,
    srcYear, 
    (SUM(TotalFarmersCovered) / SUM(TotalPopulation)) as Ratio_of_Insured_Farmers
FROM
	farmersinsurancedata
GROUP BY
	srcYear,
    srcStateName
ORDER BY 
	Ratio_of_Insured_Farmers DESC
LIMIT 
	3;




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 5.
-- String Functions [6 Marks]

-- 	Q13. 	Create StateShortName by retrieving the first 3 characters of the srcStateName for each unique state.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

WITH 
	DISTINCT_STATE AS
    (
		SELECT 
			DISTINCT srcStateName as State_Name
		FROM 
			farmersinsurancedata
	)
SELECT 
	LEFT(State_Name,3) AS StateShortName
FROM 
	DISTINCT_STATE;


-- ###

-- 	Q14. 	Retrieve the srcDistrictName where the district name starts with 'B'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT
	srcDistrictName
FROM 
	farmersinsurancedata
WHERE
	srcDistrictName 
		LIKE 
			"B%";


-- ###

-- 	Q15. 	Retrieve the srcStateName and srcDistrictName where the district name contains the word 'pur' at the end.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcStateName, 
    srcDistrictName
FROM
	farmersinsurancedata
WHERE 
	srcDistrictName 
		LIKE
			"%pur";


-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 6.
-- Joins [14 Marks]

-- 	Q16. 	Perform an INNER JOIN between the srcStateName and srcDistrictName columns to retrieve the aggregated FarmersPremiumAmount for districts where the district’s Insurance units for an individual year are greater than 10.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
    a.srcStateName,
    a.srcDistrictName,
    a.srcYear,
    SUM(a.FarmersPremiumAmount) AS TotalFarmersPremiumAmount
FROM 
    farmersinsurancedata a
INNER JOIN 
    farmersinsurancedata b
    ON 
		a.srcStateName = b.srcStateName AND 
        a.srcDistrictName = b.srcDistrictName AND 
        a.srcYear = b.srcYear
WHERE 
    b.InsuranceUnits > 10
GROUP BY 
    a.srcStateName, a.srcDistrictName, a.srcYear;



-- ###

-- 	Q17.	Write a query that retrieves srcStateName, srcDistrictName, Year, TotalPopulation for each district and the the highest recorded FarmersPremiumAmount for that district over all available years
-- 		Return only those districts where the highest FarmersPremiumAmount exceeds 20 crores.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	srcStateName,
    srcDistrictName,
    srcYear,
    TotalPopulation,
    MAX(FarmersPremiumAmount) AS HighestFramersPremium
FROM 
	farmersinsurancedata
GROUP BY
	srcStateName, 
    srcDistrictName,
    TotalPopulation,
    srcYear
HAVING	
-- scaling done by 100000
	MAX(FarmersPremiumAmount) > 2000; 

-- ###

-- 	Q18.	Perform a LEFT JOIN to combine the total population statistics with the farmers’ data (TotalFarmersCovered, SumInsured) for each district and state. 
-- 		Return the total premium amount (FarmersPremiumAmount) and the average population count for each district aggregated over the years, where the total FarmersPremiumAmount is greater than 100 crores.
-- 		Sort the results by total farmers' premium amount, highest first.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
    a.srcStateName,
    a.srcDistrictName,
    SUM(a.FarmersPremiumAmount) AS TotalFarmersPremiumAmount,
    AVG(b.TotalPopulation) AS AvgPopulation
FROM 
    farmersinsurancedata a
LEFT JOIN 
    farmersinsurancedata b
    ON a.srcStateName = b.srcStateName AND 
    a.srcDistrictName = b.srcDistrictName AND 
    a.srcYear = b.srcYear
GROUP BY 
    a.srcStateName,
    a.srcDistrictName
HAVING 
    SUM(a.FarmersPremiumAmount) > 10000  -- 100 Crores
ORDER BY 
    TotalFarmersPremiumAmount DESC;


-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 7.
-- Subqueries [10 Marks]

-- 	Q19.	Write a query to find the districts (srcDistrictName) where the TotalFarmersCovered is greater than the average TotalFarmersCovered across all records.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	srcDistrictName
FROM 
	farmersinsurancedata
WHERE 
	TotalFarmersCovered >
							(
							SELECT 
								AVG(TotalFarmersCovered)
							FROM
								farmersinsurancedata
							);


-- ###

-- 	Q20.	Write a query to find the srcStateName where the SumInsured is higher than the SumInsured of the district with the highest FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	srcStateName,
    SUM(SumInsured) AS TotalSumInsured
FROM 
	farmersinsurancedata
GROUP BY
	srcStateName
HAVING
	SUM(SumInsured) > (
					SELECT 
						SumInsured
					FROM
						farmersinsurancedata
					WHERE 
						FarmersPremiumAmount = (
												SELECT 
													MAX(FarmersPremiumAmount)
												FROM
													farmersinsurancedata
												)
					);
-- ###

-- 	Q21.	Write a query to find the srcDistrictName where the FarmersPremiumAmount is higher than the average FarmersPremiumAmount of the state that has the highest TotalPopulation.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	srcDistrictName
FROM
	farmersinsurancedata
WHERE
	FarmersPremiumAmount > (
							SELECT 
								AVG(FarmersPremiumAmount)
							FROM 
								farmersinsurancedata
							WHERE
								srcStateName = (
												SELECT 
													srcStateName
												FROM 
													farmersinsurancedata
												GROUP BY 
													srcStateName
												ORDER BY
													SUM(TotalPopulation)
												LIMIT 
													1
                                                )
							);



-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 8.
-- Advanced SQL Functions (Window Functions) [10 Marks]

-- 	Q22.	Use the ROW_NUMBER() function to assign a row number to each record in the dataset ordered by total farmers covered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	*,
    ROW_NUMBER() OVER(ORDER BY TotalFarmersCovered Desc) AS RowNumber
FROM 
	farmersinsurancedata;



-- ###

-- 	Q23.	Use the RANK() function to rank the districts (srcDistrictName) based on the SumInsured (descending) and partition by alphabetical srcStateName.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
	srcStateName,
    srcDistrictName,
    SumInsured,
    RANK() OVER(PARTITION BY srcStateName ORDER BY SumInsured DESC) AS DistrictRank
FROM
	farmersinsurancedata
ORDER BY
	srcStateName ASC;



-- ###

-- 	Q24.	Use the SUM() window function to calculate a cumulative sum of FarmersPremiumAmount for each district (srcDistrictName), ordered ascending by the srcYear, partitioned by srcStateName.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
	srcYear, 
    srcStateName,
    srcDistrictName,
    FarmersPremiumAmount,
    SUM(FarmersPremiumAmount) OVER(PARTITION BY srcStateName, srcDistrictName ORDER BY srcYear ASC) AS CumulativeSumFarmersPremiumAmount
FROM 
	farmersinsurancedata
ORDER BY
	srcStateName, 
    srcDistrictName, 
    srcYear;



-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 9.
-- Data Integrity (Constraints, Foreign Keys) [4 Marks]

-- 	Q25.	Create a table 'districts' with DistrictCode as the primary key and columns for DistrictName and StateCode. 
-- 		Create another table 'states' with StateCode as primary key and column for StateName.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

CREATE TABLE IF NOT EXISTS	
		districts (
					DistrictCode INT,
                    DistrictName VARCHAR(100),
                    StateCode INT,
                    PRIMARY KEY (DistrictCode)
					);
CREATE TABLE IF NOT EXISTS
		states(
				StateCode INT,
                StateName VARCHAR(100), 
                PRIMARY KEY (StateCode)
				);
INSERT INTO 
	districts
		(
        DistrictCode,
        DistrictName,
        StateCode
        )
			SELECT 
				DistrictCode,	
				MIN(srcDistrictName) as districtname,
				MIN(StateCode) as statecode
			FROM 
				farmersinsurancedata
			WHERE 
				DistrictCode IS NOT NULL
			GROUP BY
				DistrictCode;
					
INSERT INTO
	states	
		(
        StateCode,
        StateName
        )
			SELECT
				StateCode,
                MIN(srcStateName) as statename
			FROM
				farmersinsurancedata
			WHERE
				StateCode IS NOT NULL
			GROUP BY
				StateCode;

-- ###

-- 	Q26.	Add a foreign key constraint to the districts table that references the StateCode column from a states table.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >


ALTER TABLE	
	districts	
		ADD CONSTRAINT
			fk_statecode
				FOREIGN KEY 
					(StateCode) 
				REFERENCES
					states(StateCode);




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 10.
-- UPDATE and DELETE [6 Marks]

-- 	Q27.	Update the FarmersPremiumAmount to 500.0 for the record where rowID is 1.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

UPDATE
	farmersinsurancedata
		SET 
			FarmersPremiumAmount = 500.0
        WHERE 
			rowID = 1;




-- ###

-- 	Q28.	Update the Year to '2021' for all records where srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

UPDATE
	farmersinsurancedata
		SET	
			Year_ = "2021"
		WHERE
			srcStateName = "HIMACHAL PRADESH";


-- ###

-- 	Q29.	Delete all records where the TotalFarmersCovered is less than 10000 and Year is 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

DELETE 
	FROM
		farmersinsurancedata
	WHERE 
		TotalFarmersCovered < 10000 AND
        srcYear = 2020;


-- ###