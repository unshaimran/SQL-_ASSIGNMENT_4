-- Q1: Create a new table called sales.loyalty_programs with the following columns:
--     - program_id (INT, auto-increment starting 1, PRIMARY KEY)
--     - program_name (VARCHAR(100), NOT NULL, UNIQUE)
--     - discount_rate (DECIMAL(3,2), NOT NULL, DEFAULT 0.05, CHECK between 0.00 and 0.50)
--     - start_date (DATE, NOT NULL, DEFAULT GETDATE())
--     - end_date (DATE, NULL)

CREATE TABLE sales.loyalty (
    program_id INT IDENTITY(1,1) NOT NULL,
    program_name VARCHAR(100) NOT NULL UNIQUE,
    
    discount_rate DECIMAL(3,2) NOT NULL
        DEFAULT 0.05
        CHECK (discount_rate BETWEEN 0.00 AND 0.50),

    start_date DATE NOT NULL DEFAULT GETDATE(),
    end_date DATE NOT NULL DEFAULT GETDATE()
);

-- Q2: Add a new column 'loyalty_program_id' (INT, NULL) to the sales.customers table.

ALTER TABLE sales.customers
add [loyalty_program_id] INT null;


-- Q3: Add a FOREIGN KEY constraint to sales.customers.loyalty_program_id that references 
-- sales.loyalty_programs.program_id.

ALTER TABLE [sales].[customers]
ADD CONSTRAINT FK_customers_loyalty
FOREIGN KEY (loyalty_program_id)
REFERENCES [sales].[loyalty] (program_id);
        

-- Q4: Change the data type of sales.customers.zip_code from VARCHAR(5) to VARCHAR(10).

ALTER TABLE sales.customers
ALTER COLUMN zip_code VARCHAR(10)


-- Q5: Drop the column 'birth_date' from sales.customers (first add it if it doesn't exist, then drop it).

ALTER TABLE [sales].[customers]
ADD birth_date DATE NULL;

ALTER TABLE [sales].[customers]
DROP COLUMN birth_date



-- Q6: Create a new table production.product_reviews with appropriate columns and constraints:
--      - review_id (PK, auto-increment)
--      - product_id (FK to production.products)
--      - customer_id (FK to sales.customers)
--      - rating (TINYINT, 1-5)
--      - review_text (VARCHAR(1000))
--      - review_date (DATE, default today)

CREATE TABLE production.product_reviews (
	reviews_id INT IDENTITY(1,1) PRIMARY KEY,
	product_id INT, 
	customer_id INT,
	rating TINYINT CHECK (rating BETWEEN 1 AND 5),
	review_text VARCHAR(1000),
	review_date DATE default GETDATE(),

	CONSTRAINT FK_product_reviews_products
    FOREIGN KEY (product_id)
    REFERENCES production.products(product_id),

    CONSTRAINT FK_product_reviews_customers
    FOREIGN KEY (customer_id)
    REFERENCES sales.customers(customer_id)


)


-- Q12: Insert a new brand called 'Santa Cruz' into production.brands.

SET IDENTITY_INSERT production.brands on;
        
        INSERT INTO production.brands
        (BRAND_ID, BRAND_NAME)
        VALUES (9, 'Trek')

 SELECT * 
 FROM production.brands;


-- Q8: Insert three new categories at once: 'Mountain', 'Road', 'Hybrid'.

 SELECT * FROM production.categories;
 INSERT INTO production.categories
 (category_name)
 VALUES ('Mountain'), ('Road'), ('Hybrid')

 -- Q9: Insert a new product with the following details:
--      product_name = 'Santa Cruz Bronson'
--      brand_id = (the brand_id of 'Santa Cruz' )
--      category_id = (category_id of 'Mountain' )
--      model_year = 2025
--      list_price = 4299.99


 INSERT INTO [production].[products]
    (product_name, brand_id, category_id, model_year, list_price)
VALUES
(
    'Santa Cruz Bronson',
    (SELECT brand_id
     FROM [production].[brands]
     WHERE brand_name = 'Santa Cruz'),

    (SELECT category_id
     FROM [production].[categories]
     WHERE category_name = 'Mountain'),

    2025,
    4299.99
);

-- Q10: Copy all customers from California (state = 'CA') into a new table called sales.ca_customers_backup.

SELECT TOP 0 *
INTO [sales].[ca_customers_backup]
FROM [sales].[customers];

INSERT INTO [sales].[ca_customers_backup]
SELECT *
FROM [sales].[customers]
WHERE state = 'CA';


-- Q16: Update the phone number of customer with customer_id = 10 to '(555) 123-4567'.

UPDATE [sales].[customers]
SET phone = '(555) 123-4567'
WHERE customer_id = 10;


-- Q17: Delete all products that have list_price > 10000 and model_year < 2020

DELETE [production].[products]
WHERE list_price > 1000
AND model_year < 2020

-- Q18: Delete the loyalty_programs table you created in Q1 (clean up).

 DROP TABLE [sales].[loyalty]
