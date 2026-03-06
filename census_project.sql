CREATE DATABASE census_project;
USE census_project;
CREATE TABLE census_data (
    age INT,
    workclass VARCHAR(50),
    education VARCHAR(50),
    education_num INT,
    marital_status VARCHAR(50),
    occupation VARCHAR(50),
    relationship VARCHAR(50),
    race VARCHAR(50),
    gender VARCHAR(20),
    capital_gain INT,
    capital_loss INT,
    hours_per_week INT,
    native_country VARCHAR(50),
    income VARCHAR(20),
    income_binary INT,
    age_group VARCHAR(20)
);
SELECT COUNT(*) FROM census_data;
SELECT * FROM census_data LIMIT 10;
SELECT income,
       ROUND(AVG(age),2) AS avg_age
FROM census_data
GROUP BY income;
SELECT 
    COUNT(*) AS total_people,
    SUM(income_binary) AS high_income_count,
    ROUND(AVG(income_binary) * 100,2) AS high_income_percentage
FROM census_data;
SELECT 
    education,
    COUNT(*) AS total_people,
    ROUND(AVG(income_binary)*100,2) AS high_income_percentage
FROM census_data
GROUP BY education
ORDER BY high_income_percentage DESC;
SELECT 
    gender,
    COUNT(*) AS total_people,
    ROUND(AVG(income_binary)*100,2) AS high_income_percentage
FROM census_data
GROUP BY gender;
SELECT 
    income,
    ROUND(AVG(hours_per_week),2) AS avg_hours_worked
FROM census_data
GROUP BY income;
SELECT 
    occupation,
    SUM(income_binary) AS high_income_count
FROM census_data
GROUP BY occupation
ORDER BY high_income_count DESC
LIMIT 10;
SELECT 
    age_group,
    ROUND(AVG(income_binary)*100,2) AS high_income_percentage
FROM census_data
GROUP BY age_group
ORDER BY high_income_percentage DESC;
SELECT 
    COUNT(*) AS high_income_under_40_hours
FROM census_data
WHERE income_binary = 1
AND hours_per_week < 40;
