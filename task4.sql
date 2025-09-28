use EVLDA;

select * from car_sales;

select model,__year_resale_value ,Fuel_efficiency
from car_sales
where vehicle_type="car"
order by __year_resale_value;

select vehicle_type,
      sum(Sales_in_thousands) as sum_sales,
	  avg(Sales_in_thousands) as avg_sales,
      min(Sales_in_thousands) as min_sales,
      max(Sales_in_thousands) as Max_sales
from car_sales
group by vehicle_type;

SELECT model, Manufacturer,Fuel_capacity,Price_in_thousands
FROM car_sales
WHERE Price_in_thousands > (
    SELECT AVG(Sales_in_thousands)
    FROM car_sales
);

CREATE VIEW avg_price_by_make AS
SELECT
    Manufacturer,
    AVG(Sales_in_thousands) AS avg_price
FROM car_sales
GROUP BY Manufacturer;

select * from avg_price_by_make;

CREATE INDEX idx_manufacturer ON car_sales(Manufacturer(50));

select * from car_sales;