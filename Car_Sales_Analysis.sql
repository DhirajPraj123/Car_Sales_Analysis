use store;
Select * from car_database;
-- 1. How many cars are available in the dataset?
		select count(*)
        from car_database;

-- 2. List the distinct car brands in the dataset.

		select distinct model_number
        from car_database
        order by model_number;
-- 3. Find the number of cars per brand.
	select model_number,count(*) total_cars
	from car_database
	group by model_number
	order by total_cars;
    
-- 4. What is the average price of cars by brand?
select model_number, avg(total_price) as total_avgprice
from car_database
group by model_number
order by total_avgprice;

-- 5. Get the top 5 most expensive cars.
select model_number, total_price
from car_database
order by total_price desc
limit 5;

-- 6. Find the cheapest car for each brand.
select model_number, min(total_price) as Cheapest_price
from car_database
group by model_number;

-- 7. Retrieve the cars with mileage greater than 20 km/l.
select model_number, total_price
from car_database
where total_price >=150000
limit 5 ;

-- 8. Find the average mileage for each fuel type.
select c_id, model_number, avg(total_price)
from car_database
group by c_id;

-- 9. Count cars by transmission type.
select c_f_n, count(*) total_sales
from car_database
group by c_f_n;

-- 10. Find the oldest and newest cars in the dataset.
select min(manu_date) as oldest_year, max(manu_date) as newest_year
from car_database;

-- 11. Get the average horsepower of cars grouped by brand.
select model_number, avg(qty) as Total_avg_qty
from car_database
group by model_number;

-- 12. Which brand has the highest average resale value (price)?
select model_number, avg(total_price) as total
from car_database
group by model_number
order by total desc
limit 1;

-- 13. Find cars priced between 5,00,000 and 10,00,000 INR.
select model_number, total_price from car_database
where total_price between 150000 and 250000
order by total_price;

-- 14. List the number of cars available per year.
select  manu_date, count(*) from car_database
group by manu_date
order by manu_date;

-- 15. Find the top 3 qty types with the highest number of cars.
select model_number, count(qty) as Total_Qty
from car_database
group by model_number
order by total_qty
limit 3;








