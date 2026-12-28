1. Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates

SELECT store_id,  first_name,  last_name, email,  address_id, active, create_date, last_update,
       COUNT(*) AS duplicate_count FROM customer
GROUP BY store_id, first_name, last_name, email, address_id, active, create_date, last_update
HAVING COUNT(*) > 1;


2. Number of times letter 'a' is repeated in film descriptions

SELECT SUM(
    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'a', ''))
) AS total_a_count
FROM film;

3. Number of times each vowel is repeated in film descriptions 

SELECT 'a' AS vowel,
       SUM(CHAR_LENGTH(LOWER(description)) -
           CHAR_LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_count
FROM film

UNION ALL

SELECT 'e',
       SUM(CHAR_LENGTH(LOWER(description)) -
           CHAR_LENGTH(REPLACE(LOWER(description), 'e', '')))
FROM film

UNION ALL

SELECT 'i',
       SUM(CHAR_LENGTH(LOWER(description)) -
           CHAR_LENGTH(REPLACE(LOWER(description), 'i', '')))
FROM film

UNION ALL

SELECT 'o',
       SUM(CHAR_LENGTH(LOWER(description)) -
           CHAR_LENGTH(REPLACE(LOWER(description), 'o', '')))
FROM film

UNION ALL

SELECT 'u',
       SUM(CHAR_LENGTH(LOWER(description)) -
           CHAR_LENGTH(REPLACE(LOWER(description), 'u', '')))
FROM film;


4. Display the payments made by each customer
        1. Month wise
        
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       MONTH(payment_date) AS payment_month,
       COUNT(*) AS total_payments,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id,
         YEAR(payment_date),
         MONTH(payment_date)
ORDER BY customer_id, payment_year, payment_month;

        2. Year wise
        
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       COUNT(*) AS total_payments,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, payment_year;

        3. Week wise
        
SELECT customer_id,
       YEARWEEK(payment_date, 1) AS payment_year_week,
       COUNT(*) AS total_payments,
       SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, YEARWEEK(payment_date, 1)
ORDER BY customer_id, payment_year_week;

5. Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date


SELECT
    CASE
        WHEN (
            YEAR('2024-01-01') % 400 = 0
            OR (
                YEAR('2024-01-01') % 4 = 0
                AND YEAR('2024-01-01') % 100 <> 0
            )
        )
        THEN 'Leap Year'
        ELSE 'Not a Leap Year'
    END AS result;
    
    
6. Display number of days remaining in the current year from today.

SELECT DATEDIFF(
    MAKEDATE(YEAR(CURDATE()) + 1, 1),
    CURDATE()
) AS remaining_days;

7. Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.

SELECT payment_id,
       payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment;