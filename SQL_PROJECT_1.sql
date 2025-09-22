---create table --
create table retail_sales
                         (
                          transactions_id int PRIMARY KEY,
						  sale_date	date,
						  sale_time	time,
						  customer_id int,	
						  gender varchar(15),	
						  age	int,
						  category varchar(15),	 
						  quantiy int,	
						  price_per_unit float,	
						  cogs	float,
						  total_sale float
                         );

select * from retail_sales
limit 10

select count(*) from retail_sales

---DATA CLEANING-
select * from retail_sales
where 
     transactions_id is null
	 or
	 sale_date is null
	 or
	 sale_time is null
	 or
	 customer_id is null
	 or
	 gender is null
	 or
	 age is null
	 or
	 category is null
	 or
	 quantiy is null
	 or
	 price_per_unit is null
	 or
	 cogs is null
	 or
	 total_sale is null;
	 

delete  from retail_sales
where 
     transactions_id is null
	 or
	 sale_date is null
	 or
	 sale_time is null
	 or
	 customer_id is null
	 or
	 gender is null
	 or
	 age is null
	 or
	 category is null
	 or
	 quantiy is null
	 or
	 price_per_unit is null
	 or
	 cogs is null
	 or
	 total_sale is null;
	 
---DATA EXPLORATION--

--Q.1 write a sql query to retrieve all columns for sales made on 2022-11-05

select *
from retail_sales
where sale_date='2022-11-05';

--Q.2 write a sql query to retrieve all transactions where the category is 'clothing' and the quantity sold is more than 10 in the month of nov_2022

select *
from retail_sales
where category='clothing'
      and
	  quantiy >= 4
	  and
	  to_char(sale_date, 'yyyy-mm')= '2022-11';
      
--Q.3 write a sql query to calculate the total sales (total_sales) for each category.

select category, 
sum(total_sale) AS net_sale,
count(*) as total_orders
from retail_sales
group by 1;

--Q.4 write a sql query to find the average age of customer who purchased items from the 'beauty' category.

select round(avg(age),2) AS avg_age
from retail_sales
where category='Beauty'

--Q.5 write a sql query to find all transactions where the total_sale is greater than 1000

select *
from retail_sales
where total_sale > 1000;

--Q.6 write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category

select gender,
       category,
	   count(*)AS total_transactions
from retail_sales
group by gender,category;

--.Q.7 write a SQl query to calculate the average sale for each month. find out best selling month in each year

select * from
(select 
      EXTRACT(YEAR FROM sale_date) AS year,
	  EXTRACT(MONTH FROM sale_date) AS month,
	  avg(total_sale) as avg_sale,
	  RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY Avg(total_sale) DESC) AS RANK
FROM retail_sales
GROUP BY 1,2
)as t1
where rank = 1;

--Q.8 write a SQL query to find the top 5 customers based on the highest total sales

select customer_id,
sum(total_sale)as total_sales
FROM retail_sales
group by 1
order by 2 desc
limit 5;

--Q.9 write a SQL query to find the number of unique customer who purchsed items from each category

select 
      category,
	  count(distinct customer_id)AS unique_customer
from retail_sales
group by category;

--Q.10 write a SQL query to create each shift and number of orders (exmple morning <=12, afternoon between 12&17,evening > 17)

with hourly_sale
as
(
select *,
     case
	     when EXTRACT(hour from sale_time)<= 12 then 'MORNING'
		 when EXTRACT(hour from sale_time) BETWEEN 12 AND 17 then 'AFTERNOON'
		 ELSE 'EVENING'
		 END AS shift
FROM retail_sales
)
select 
      shift,
	  count(*) as total_orders
from hourly_sale
group by shift
	  