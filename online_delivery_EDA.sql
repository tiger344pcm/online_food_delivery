   --  Customer Segmentation and Analysis of a Food Delivery Service 
   
   -- PROJECT DESCRIPTION:
   -- This project utilizes a dataset from a food delivery service-
   -- to perform a comprehensive analysis of customer- 
   -- demographics, behavior, and preferences. The goal is to- 
   -- provide data-driven insights that can inform marketing-
   -- strategies, improve customer experience, and optimize business operations......
   
   -- Questions and Analysis to Perform : 
     -- 1. Exploratory Data Analysis (EDA) and Data Cleaning:-
     -- What is the total number of unique customers in the dataset?
SELECT 
    COUNT(DISTINCT age) AS unique_customers
FROM
    online_delivery1;
    
-- Check for any missing or incoonsistent data.
SELECT 
    *
FROM
    online_delivery1
WHERE
    age IS NULL OR gender IS NULL
        OR marital_status IS NULL;
    
-- Describe the overall distribution of customers by Age, Gender and Marital_Status
SELECT 
    COUNT(age) AS customers, marital_status
FROM
    online_delivery1
GROUP BY marital_status;    

-- What are the most common Occupation and Educational_Qualification among the customers?
SELECT 
    Occupation, Educational_Qualifications, COUNT(Age) as Number_of_Customers
FROM
    online_delivery1
GROUP BY Occupation , Educational_Qualifications;

 
    -- 2. Geographic and Demographic Insights:
-- How are customers distributed geographically based on thier Pin-code ? 
-- Can you identify the top 5 pin codes with the highest customer density?
SELECT 
    gender,
    Occupation,
    marital_status,
    pin_code,
    COUNT(pin_code) AS Number_of_Orders
FROM
    online_delivery1
GROUP BY gender , Occupation , marital_status , pin_code
ORDER BY COUNT(pin_code) DESC
LIMIT 5;  

-- What is the average age of customers in the top 3 most populous pin codes?
 SELECT 
    gender,
    Occupation,
    marital_status,
    pin_code,
    ROUND(AVG(age), 2) as Avg_age,
    COUNT(pin_code) AS Number_of_Orders
FROM
    online_delivery1
GROUP BY gender , Occupation , marital_status , pin_code
ORDER BY COUNT(pin_code) DESC
LIMIT 3;  
-- Insight:
-- The top 5 pin codes with highest customer density are the mostly urban areas with higher order frequency.


-- Is there any correlation between family_size and a customers pin_codes?
SELECT 
    Family_size, pin_code, COUNT(pin_code) AS Number_of_Family
FROM
    online_delivery1
GROUP BY Family_size , pin_code
ORDER BY COUNT(pin_code) DESC;
-- Insights :
-- Pin_code 560009 it is having correlation lik from here we have 15 house with the 3 member in family size.

-- 3. Customer Behavior and Segmentation:
-- Segmentation by Income: 
  -- Analyze the distribution of customers across the different Monthly_Income categories.
SELECT 
    Monthly_income, COUNT(age) AS Number_Of_Customers
FROM
    online_delivery1
GROUP BY Monthly_income;

-- Is there any Educational_Qualification or Occupation accros different income levels?
SELECT 
	Occupation,
    Educational_Qualifications,
    Monthly_income,
	COUNT(Monthly_income) as Number_of_employees
FROM
    online_delivery1
GROUP BY Occupation , Monthly_income , Educational_Qualifications;

-- Segmentation  by Medium:-
-- What are the most common mediums for placing orders(Medium_(P1) and Medium_(p2)
--                   alter table online_delivery1 rename column  `Medium_(P1)` to Medium_P1;
--                   alter table online_delivery1 rename column  `Medium_(P2)` to Medium_P2;

SELECT 
    Medium_p1, medium_p2, COUNT(Occupation) AS Number_of_orders
FROM
    online_delivery1
GROUP BY Medium_p1 , medium_p2
ORDER BY COUNT(Occupation) DESC;


-- Is there a relationship between monthly_income and the preferred orders medium? 
-- For examples, do higher -income customers preferred a different method compared to the lower - income customers?
SELECT 
    Age,
    gender,
    marital_status,
    Monthly_Income,
    medium_p1,
    COUNT(Monthly_Income)
FROM
    online_delivery1
GROUP BY Age , gender , Monthly_Income , marital_status , medium_p1;


-- Do Walk-in customers have different demographic profiles (Age, Gender)compared to food delivery apps customers
SELECT 
    age, gender, medium_p1
FROM
    online_delivery1
WHERE
    medium_p1 = 'Walk-in';

# It show us most of the customers who places orders with walk-in they are under 25 

SELECT 
    Occupation,
    Educational_Qualifications,
    COUNT(Age) AS Number_of_Customers
FROM
    online_delivery1
GROUP BY Occupation , Educational_Qualifications;

-- CONCLUSION:
-- This EDA reveals:
-- 1. The majority of customers are aged 25–40 and prefer app-based ordering.
-- 2. Higher-income customers mostly use online mediums.
-- 3. Certain pin codes have strong family-based order patterns.
-- These insights can help optimize marketing campaigns and improve delivery network planning.
