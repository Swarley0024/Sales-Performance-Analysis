use superstore;

select
	sum(cast(sales as decimal(10, 2)))
    as total_sales,
    sum(cast(profit as decimal(10, 2)))
    as total_profit
from sales;

select
	region,
    round(sum(cast(sales as decimal(10,2))))
    as total_sales
    from sales
    group by region
    order by total_sales desc;
    
select
	region,
    round(sum(cast(profit as decimal(10,2))))
    as total_profit
    from sales
    group by region
    order by total_profit desc;
    
select
	category,
    round(sum(cast(sales as decimal(10,2))))
    as total_sales
    from sales
    group by category
    order by total_sales desc;
    
select
	category,
    round(sum(cast(profit as decimal(10,2))))
    as total_profit
    from sales
    group by category
    order by total_profit desc;
    
select
	product_name,
    round(sum(cast(sales as decimal(10,2))))
    as total_sales
    from sales
    group by product_name
    order by total_sales desc
    limit 10;
    
select
	product_name,
    round(sum(cast(profit as decimal(10,2))))
    as total_profit
    from sales
    group by product_name
    order by total_profit asc
    limit 10;
    
select
	date_format(order_date, '%Y-%m') as month,
		round(sum(cast(sales as
    decimal(10,2))), 2) as total_sales
    from sales
    group by month
    order by month;
    
select
	date_format(order_date,'%Y - %m') as 
    month,
		round(sum(cast(profit as
	decimal(10,2))), 2) as total_profit
    from sales
    group by month
    order by month;
    
select
	segment,
    round(avg(cast(sales as decimal(10,2))),2 ) as avg_sales
    from sales
    group by segment
    order by avg_sales desc;

select sum(cast(sales as decimal(10,2)))
	as total_sales,
		sum(cast(profit as decimal(10,2)))
    as total_profit
from sales;
    
select
	count(distinct order_id) as
total_orders
from sales;
    
select 
	avg(cast(sales as decimal(10,2)))
as average
from sales;
    
select
	round(
		(
			sum(cast(profit as
decimal(10,3))) /
			sum(cast(sales as
decimal(10,2)))
		) * 100,
	2) as profit
from sales;
    
