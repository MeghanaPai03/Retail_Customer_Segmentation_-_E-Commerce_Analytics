use RetailCustomerSegmentation

-- customer  retention analysis
	---> how many repeat customers ? 
	---> what % of customers purchase more than once ?

;with customer_orders as
(
	select
		c.customer_unique_id,
		count(distinct o.order_id) as total_orders
	from customers c
	join orders o
		on c.customer_id = o.customer_id
	group by c.customer_unique_id
)
select
	count(*) as repeat_customers
from customer_orders
where total_orders > 1  -- 2997

select count(distinct customer_unique_id) as total_customers
from customers -- 96096

-- 2997/96096 * 100 = approx. 3.12%

select max(order_purchase_timestamp) as end_date from orders

-- creating RFM base table
select 
	c.customer_unique_id,
	datediff(
		day,
		max(o.order_purchase_timestamp),
		'2018-10-17'
	) as Recency,
	count(distinct o.order_id) as Frequency,
	round(sum(oi.item_total_value),2) as Monetary
from customers c
join orders o
	on c.customer_id = o.customer_id
join order_items oi
	on o.order_id = oi.order_id
group by c.customer_unique_id
order by Monetary desc


select top 10
	c.customer_unique_id,
	datediff(
		day,
		max(o.order_purchase_timestamp),
		'2018-10-17'
	) as Recency,
	count(distinct o.order_id) as Frequency,
	round(sum(oi.item_total_value),2) as Monetary
from customers c
join orders o
	on c.customer_id = o.customer_id
join order_items oi
	on o.order_id = oi.order_id
group by c.customer_unique_id
order by Monetary desc

-- creating a view
go
create view vm_rfm_base1 as
select
	c.customer_unique_id,
	datediff(
		day,
		max(o.order_purchase_timestamp),
		'2018-10-17'
	) as Recency,
	count(distinct o.order_id) as Frequency,
	round(sum(oi.item_total_value),2) as Monetary
from customers c
join orders o
	on c.customer_id = o.customer_id
join order_items oi
	on o.order_id = oi.order_id
group by c.customer_unique_id

