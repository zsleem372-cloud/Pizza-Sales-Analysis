CREATE DATABASE PizzaSales


USE PizzaSales


SELECT COUNT(*) as 'total order'
FROM orders

select count(*) as 'order_details'
from order_details

select count(*) as 'pizza_types'
from pizza_types

select count(*) as 'pizzas'
from pizzas


select count(*) as 'total rows', count(DISTINCT order_id)as 'Unique_Orders'
from orders

select count(*) as 'total rows', count(DISTINCT order_details_id)as 'Unique_Orders'
from order_details


select count(*) as 'total rows', count(DISTINCT pizza_id)as 'Unique_Orders'
from pizzas

select count(*) as 'total rows', count(DISTINCT pizza_type_id)as 'Unique_Orders'
from pizza_types

SELECT COUNT(*) AS Missing_Orders
FROM order_details od
LEFT JOIN orders o
    ON od.order_id = o.order_id
WHERE o.order_id IS NULL

SELECT COUNT(*) AS Missing_Pizzas
FROM order_details od
LEFT JOIN pizzas p
    ON od.pizza_id = p.pizza_id
WHERE p.pizza_id IS NULL


SELECT COUNT(*) AS Missing_Pizza_Types
FROM pizzas p
LEFT JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE pt.pizza_type_id IS NULL

select min(date)as 'first date', MAX(date) as'last date'
from orders


---- kpis


---1) Total Revenue

select sum(price*quantity) as 'Total Revenue'
from pizzas p join order_details o
on p.pizza_id = o.pizza_id


----2) Average Order Value

select sum(price*quantity)/count(distinct order_id) as 'Average Order'
from pizzas p join order_details o
on p.pizza_id = o.pizza_id



-- 3) Total Pizzas Sold

select sum(quantity) as 'Total Pizzas Sold'
from order_details


-- 4) Total Orders

SELECT COUNT(*) as 'total order'
FROM orders



-- 5) Average Pizza per Order


select sum(quantity) /count(distinct order_id) as 'Average Pizza per Order'
from  order_details 



-- QUESTIONS TO ANSWER 


-- 1) Daily Trends for Total Orders

select left(datename(weekday,date),3) as 'day name',COUNT(order_id) AS Total_Orders
from orders
group by  left(datename(weekday,date),3),DATEPART(WEEKDAY, date)
order by DATEPART(WEEKDAY, date) 



-- 2) Hourly Trend for Total Orders حساب عدد الطلبات فى الساعه

select DATEPART(hour, time) as'hour',COUNT(order_id) AS Total_Orders
from orders
group by DATEPART(hour, time)
order by DATEPART(hour, time)



-- 3) Percentage of Sales by Pizza Category

select category,sum(price*quantity) as 'Total Revenue', round( sum(price*quantity)*100.0/(select sum(pizzas.price*order_details.quantity)
from pizzas  join order_details  on pizzas.pizza_id = order_details.pizza_id ),2) as 'Percentage_of_Sales'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps
on p.pizza_type_id= ps.pizza_type_id
GROUP BY category


-- 4) Percentage of Sales by Pizza Size

select size,sum(price*quantity) as 'Total Revenue',
round( sum(price*quantity)*100.0/(select sum(pizzas.price*order_details.quantity)
from pizzas  join order_details  on pizzas.pizza_id = order_details.pizza_id ),2) as 'Percentage_of_Sales'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id 
GROUP BY size


-- 5) Total Pizzas Sold by Pizza Category

select category ,sum(quantity) as'quantity_sold'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps
on p.pizza_type_id= ps.pizza_type_id
GROUP BY category
order by quantity_sold desc


-- 6) Top 5 Best Sellers by Total Pizzas Sold

select top 5 name,sum(quantity) as 'total_pizzas_sold'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps
on p.pizza_type_id= ps.pizza_type_id
GROUP BY name
order by total_pizzas_sold desc


-- 7) Bottom 5 Worst Sellers by Total Pizzas Sold

select top 5 name,sum(quantity) as 'total_pizzas_sold'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps
on p.pizza_type_id= ps.pizza_type_id
GROUP BY name
order by total_pizzas_sold ASC


--8) orders by categories and dates

select category,size,name,date,time,count(distinct o.order_id)as Total_Orders,SUM(price * quantity) AS 'total_sales'
from pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps 
on p.pizza_type_id= ps.pizza_type_id join orders o
on o.order_id = od.order_id
group by category,size,name,date,time
ORDER BY date, time


--9)Top 5 Pizzas by Revenue

select top 5 name, sum(price*quantity) as 'Total Revenue'
from Pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps 
on p.pizza_type_id= ps.pizza_type_id
group by name
order by sum(price*quantity) desc


--10)Bottom 5 Pizzas by Revenue

select top 5 name, sum(price*quantity) as 'Total Revenue'
from Pizzas p join order_details od
on p.pizza_id = od.pizza_id join pizza_types ps 
on p.pizza_type_id= ps.pizza_type_id
group by name
order by sum(price*quantity) asc

--11)Monthly Revenue Trend


select MONTH(date) as 'Monthly',sum(price*quantity) as 'Total Revenue'
from Pizzas p join order_details od
on p.pizza_id = od.pizza_id join orders o
on od.order_id=o.order_id
GROUP BY MONTH(date)
order by MONTH(date)


---12)Monthly Pizza Quantity Trend

select MONTH(date) as 'Monthly',sum(quantity) as 'total sold'
from order_details od join orders o
on od.order_id=o.order_id
GROUP BY MONTH(date)
order by MONTH(date)


--13)Average Order Value by Month

select sum(price*quantity)/count(distinct o.order_id) as 'Average Order',MONTH(date)as 'Monthly'
from Pizzas p join order_details od
on p.pizza_id = od.pizza_id join orders o
on od.order_id=o.order_id
GROUP BY MONTH(date)
order by MONTH(date)























