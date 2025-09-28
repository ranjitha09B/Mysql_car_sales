# Mysql_car_sales  
✅ 1. Dataset Overview
The dataset (car_sales) was inspected using:

SELECT * FROM car_sales;  
This helped verify the structure and understand fields such as model, manufacturer, price, sales, fuel capacity, vehicle type, and resale value.

✅ 2. Car-Specific Analysis
SELECT model, __year_resale_value, Fuel_efficiency
FROM car_sales
WHERE vehicle_type = 'car'
ORDER BY __year_resale_value;


Purpose:
To examine resale value and fuel efficiency specifically for cars.

Insights:

Models are sorted by resale value (ascending).

Useful for identifying both high- and low-value vehicles in terms of efficiency and resale performance.

✅ 3. Sales Summary by Vehicle Type
SELECT vehicle_type,
       SUM(Sales_in_thousands) AS sum_sales,
       AVG(Sales_in_thousands) AS avg_sales,
       MIN(Sales_in_thousands) AS min_sales,
       MAX(Sales_in_thousands) AS max_sales
FROM car_sales
GROUP BY vehicle_type;


Purpose:
To assess overall sales performance across different types of vehicles.

Insights:

Helps identify which category generates maximum sales.

Useful for trend analysis, planning, and business decisions.

✅ 4. Premium Vehicle Identification
SELECT model, Manufacturer, Fuel_capacity, Price_in_thousands
FROM car_sales
WHERE Price_in_thousands > (
      SELECT AVG(Sales_in_thousands)
      FROM car_sales
);


Purpose:
To identify vehicles priced above the average sales benchmark.

Insights:

Highlights premium segment cars.

Useful for comparing pricing trends and market positioning.

✅ 5. View for Manufacturer-Level Insights
CREATE VIEW avg_price_by_make AS
SELECT Manufacturer,
       AVG(Sales_in_thousands) AS avg_price
FROM car_sales
GROUP BY Manufacturer;


To verify the view:

SELECT * FROM avg_price_by_make;


Purpose:
To create a reusable summary of average sales per manufacturer.

Insights:

Simplifies reporting.

Enables brand-based performance comparison.

✅ 6. Query Optimization with Index
CREATE INDEX idx_manufacturer ON car_sales(Manufacturer(50));


Purpose:
To improve query speed for filtering or grouping by Manufacturer.

Impact:

Faster execution for joins, WHERE filters, and aggregations.

Avoided BLOB/TEXT index length error by specifying (50).

✅ Summary Table
* Area	Outcome
* Data Inspection	Verified table contents
* Car Filtering	Models ranked by resale & efficiency
* Vehicle-Type Sales	Aggregated performance insights
* Premium Model Detection	Compared price vs. avg sales
* View Creation	avg_price_by_make for reuse
* Performance Tuning	Index added for faster queries
