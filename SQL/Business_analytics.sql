 use RetailCustomerSegmentation

-- how much revenue has the company generated ? 

select round(sum(item_total_value),2) as Total_Revenue from order_items

-- how many orders were placed ? 

select count(distinct order_id) as Total_Orders from orders

-- how many unique customers purchased ? 

select count(distinct customer_unique_id) as Total_Customers from customers

-- how much does a customer spend per order on average ?

select round(sum(item_total_value)/count(distinct order_id),2) as Average_Order_Value 
from order_items

-- how satisfied are customers overall ? 

select round(avg(review_score),2) as Average_Review_Score
from reviews

-- what percentage of orders are delivered late ?

select round(100.0 * sum( case when late_delivery_flag = 1 then 1 else 0 end )/count(*),2) as Late_Delivery_Percentage 
from orders

-- how long does delivery take on average ? 

select round(avg(delivery_days),2) as Average_Delivery_Days
from orders

-- is the business growing yeay over year ?

select 
	o.order_year,
	round(sum(oi.item_total_value),2) as Revenue
from orders o
join order_items oi
	on o.order_id = oi.order_id
group by o.order_year
order by o.order_year

-- which months generate the most revenue ? 

select 
	o.year_month,
	round(sum(oi.item_total_value),2) as Revenue 
from orders o
join order_items oi
	on o.order_id = oi.order_id
group by o.year_month
order by o.year_month

-- which top 10 categories drive the business ?

select top 10 
	p.product_category_name,
	round(sum(oi.item_total_value),2) as Revenue 
from order_items oi
join products p
	on oi.product_id = p.product_id
group by p.product_category_name
order by Revenue desc

-- which top 10 states generate the most revenue ? 

select top 10
	c.customer_state,
	round(sum(oi.item_total_value),2) as Revenue
from customers c
join orders o
	on c.customer_id = o.customer_id
join order_items oi
	on o.order_id = oi.order_id
group by c.customer_state
order by Revenue desc

