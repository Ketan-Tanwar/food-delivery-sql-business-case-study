CREATE DATABASE food_delivery;

USE food_delivery;

CREATE TABLE customers ( 
customer_id INT, 
customer_name VARCHAR(50), 
city VARCHAR(30), 
age INT 
);

INSERT INTO customers VALUES 
(1, 'Riya', 'Bangalore', 24), 
(2, 'Aman', 'Mumbai', 29), 
(3, 'Sneha', 'Pune', 22), 
(4, 'Karan', 'Bangalore', 31), 
(5, 'Meera', 'Delhi', 27), 
(6, 'Rahul', 'Mumbai', 35), 
(7, 'Ananya', 'Chennai', 23), 
(8, 'Vivek', 'Bangalore', 28);

CREATE TABLE restaurants ( 
restaurant_id INT, 
restaurant_name VARCHAR(60), 
cuisine VARCHAR(30), 
city VARCHAR(30) 
);

INSERT INTO restaurants VALUES 
(101, 'Spice Route', 'Indian', 'Bangalore'), 
(102, 'Pizza Hub', 'Italian', 'Mumbai'), 
(103, 'Dosa Corner', 'South Indian', 'Bangalore'), 
(104, 'Burger House', 'Fast Food', 'Pune'), 
(105, 'The Chinese Bowl', 'Chinese', 'Delhi'), 
(106, 'Green Leaf', 'Healthy', 'Mumbai'), 
(107, 'Royal Biryani', 'Indian', 'Hyderabad');

CREATE TABLE orders ( 
order_id INT, 
customer_id INT, 
restaurant_id INT, 
order_amount INT, 
order_status VARCHAR(20) 
);

INSERT INTO orders VALUES 
(1001, 1, 101, 450, 'Delivered'), 
(1002, 2, 102, 650, 'Delivered'), 
(1003, 3, 104, 320, 'Cancelled'), 
(1004, 1, 103, 280, 'Delivered'), 
(1005, 4, 101, 520, 'Delivered'), 
(1006, 5, 105, 750, 'Pending'), 
(1007, 6, 106, 400, 'Delivered'), 
(1008, 2, 102, 850, 'Delivered'), 
(1009, 4, 103, 300, 'Delivered'), 
(1010, 3, 104, 450, 'Delivered'), 
(1011, 8, 101, 600, 'Pending'), 
(1012, 6, 106, 550, 'Delivered');

Describe Customers;
Describe Restaurants;
Describe Orders;

Select * from Customers;
Select * from Restaurants;
Select * from Orders;

-- Q1. Display all customers. 
select *
from Customers;

-- Q2. Display only customer name and city.
select customer_name, city
from customers;

-- Q3. Display restaurant name and cuisine.
select restaurant_name, cuisine
from Restaurants;

-- Q4. Display order ID and order amount. 
select order_ID, order_amount
from Orders;

-- Q5. Display customer name as Customer.
select customer_name as Customer
from customers;

-- Q6. Display order amount as Amount Paid.
select order_amount as Amount_Paid
from orders;

-- Q7. Display all different customer cities. 
select distinct city as customer_cities
from customers;

-- Q8. Display all different cuisines. 
select distinct cuisine as cuisines
from Restaurants;

-- Q9. Display all different order statuses.
select distinct order_status as order_statuses
from Orders;

-- Q10. Display the different cities in which restaurants are located.
select distinct city as cities
from Restaurants;

-- Q11. Find customers who live in Bangalore.
select customer_name as customers
from Customers
where city = "Bangalore";

-- Q12. Find customers who are older than 25. 
select customer_name as customers
from Customers
where age > 25;

-- Q13. Find restaurants serving Indian cuisine. 
select restaurant_name as restaurants
from Restaurants
where cuisine = "Indian";

-- Q14. Find orders above ₹500.
select order_id as orders
from Orders
where order_amount > 500;

-- Q15. Find orders below ₹400.
select order_id as orders
from Orders
where order_amount < 400;

-- Q16. Find all delivered orders. 
select order_id as delivered_orders
from Orders
where order_status = "delivered";

-- Q17. Find all pending orders.
select order_id as pending_orders
from Orders
where order_status = "pending";

-- Q18. Find customers from Bangalore who are older than 25.
select customer_name as customers
from Customers
where city = "Bangalore" and age > 25;

-- Q19. Find orders between ₹400 and ₹700.
select order_id as orders
from Orders
where order_amount between 400 and 700;

-- Q20. Find customers whose name starts with A.
select customer_name as customers
from Customers
where customer_name like "A%";

-- Q21. Find customers whose name starts with R. 
select customer_name as customers
from Customers
where customer_name like "R%";

-- Q22. Find customers whose name ends with a.
select customer_name as customers
from Customers
where customer_name like "%a";

-- Q23. Find customers whose name contains e.
select customer_name as customers
from Customers
where customer_name like "%e%";

-- Q24. Find restaurants whose name contains House. 
select restaurant_name as restaurants
from Restaurants
where restaurant_name like "%House%";

-- Q25. Find restaurants whose name starts with S. 
select restaurant_name as restaurants
from Restaurants
where restaurant_name like "S%";

-- Q26. Find cuisines containing the word Indian.
select cuisine as cuisines
from Restaurants
where cuisine like "%Indian%";

-- Q27. How many customers are there in each city? 
select city, count(customer_id) as customers
from Customers
group by city;

-- Q28. How many restaurants are there in each city? 
select city, count(restaurant_id) as restaurants
from Restaurants
group by city;

-- Q29. How many restaurants serve each cuisine?
select cuisine, count(restaurant_id) as restaurants
from Restaurants
group by cuisine;

-- Q30. How many orders are there for each order status?
select order_status, count(order_id) as orders
from Orders
group by order_status;

-- Q31. Find the total order amount for each order status. 
select order_status, sum(order_amount) as total_order_amount
from Orders
group by order_status;

-- Q32. Find the average order amount for each order status.
select order_status, avg(order_amount) as average_order_amount
from Orders
group by order_status;

-- Q33. Find the total sales generated by each restaurant. 
select restaurant_id as restaurant, sum(order_amount) as total_sales
from Orders
group by restaurant_id;

-- Q34. Find cities having more than 2 customers.
select city as cities, count(customer_id) as customers
from customers
group by city
having count(customer_id) > 2;

-- Q35. Find cuisines having more than 1 restaurant. 
select cuisine as cuisines, count(restaurant_id) as restaurant
from Restaurants
group by cuisine
having count(restaurant_id) > 1;

-- Q36. Find restaurants having more than 1 order. 
select restaurant_id as restaurants, count(order_id) as orders
from Orders
group by restaurant_id
having count(order_id) > 1;

-- Q37. Find restaurants whose total order amount is greater than ₹800.
select restaurant_id as restaurants, sum(order_amount) as total_order_amount
from Orders
group by restaurant_id
having sum(order_amount) > 800;

-- Q38. Find order statuses having more than 2 orders.
select order_status as order_statuses, count(order_id) as orders
from Orders
group by order_status
having count(order_id) > 2;

-- Q39. Display the first 5 customers.
select customer_name as customers
from Customers
limit 5;

-- Q40. Display the first 3 restaurants. 
select restaurant_name as restaurants
from Restaurants
limit 3;

-- Q41. Display the first 5 orders. 
select order_id as orders
from Orders
limit 5;

-- Q42. Display the first 3 orders having an amount greater than ₹500.
select order_id as orders, order_amount as amount
from Orders
where order_amount > 500
limit 3;

-- Q43. Display customer name, order ID and order amount for customers who have placed an order. 
select c.customer_name, o.order_id, o.order_amount
from Customers c
inner join Orders o
on c.customer_id = o.customer_id;

-- Q44. Display customer name and order status. 
select c.customer_name, o.order_status
from Customers c
inner join Orders o
on c.customer_id = o.customer_id;

-- Q45. Display customer name and restaurant name. 
select c.customer_name, r.restaurant_name
from Customers c
inner join Restaurants r
on c.city = r.city;

-- Q46. Display customer name, restaurant name and order amount.
select c.customer_name, r.restaurant_name, o.order_amount
from Customers c
inner join Restaurants r
on c.city = r.city
inner join Orders o
on r.restaurant_id = o.restaurant_id;

-- Q47. Display all orders placed by Riya.
select o.order_id as orders, c.customer_name as customers
from Orders o
inner join Customers c
on o.customer_id = c.customer_id
where c.customer_name = "Riya";

-- Q48. Display all orders placed at Spice Route.
select order_id as orders, r.restaurant_name as restaurants
from Orders o
inner join Restaurants r
on o.restaurant_id = r.restaurant_id
where r.restaurant_name = "Spice Route";

-- Q49. Display all customers, along with their orders. 
select c.customer_name as customers, order_id as orders
from Customers c
left join Orders o
on c.customer_id = o.customer_id;

-- Q50. Display all customers and the restaurants they ordered from. 
select c.customer_name as customers, r.restaurant_name as restaurants
from Customers c
left join Restaurants r
on c.city = r.city;

-- Q51. Display all customers from Bangalore and their orders. 
select c.customer_name as customers, c.city as city, o.order_id as orders
from Customers c
left join Orders o
on c.customer_id = o.customer_id
where c.city = "Bangalore";

-- Q52. Find customers who have never placed an order.
select c.customer_name as customers
from Customers c
left join Orders o
on c.customer_id = o.customer_id
where o.customer_id is null;

-- Q53. Display all orders and the corresponding customer names.
select o.order_id as orders, c.customer_name as customer_names
from Orders o
right join Customers c
on o.customer_id = c.customer_id;

-- Q54. Display all orders and the corresponding restaurant names. 
select o.order_id as orders, r.restaurant_name as restaurant_names
from Orders o
right join Restaurants r
on o.restaurant_id = r.restaurant_id;

-- Q55. Display all restaurants, including restaurants that have received no orders. 
select r.restaurant_name as restaurants
from Restaurants r
right join Orders o
on r.restaurant_id = o.restaurant_id
where o.restaurant_id is null;

-- Q56. Display all customers and all orders, whether they have a match or not. 
select c.customer_name as customers, o.order_id as orders
from Customers c
left join Orders o
on c.customer_id = o.customer_id
Union
select o.order_id as orders, c.customer_name as customers
from Orders o
right join Customers c
on o.customer_id = c.customer_id;

-- Q57. Display all restaurants and all orders, including restaurants with no orders. 
select r.restaurant_name as restaurants, o.order_id as orders
from Restaurants r
left join Orders o
on r.restaurant_id = o.restaurant_id
Union
select o.order_id as orders, r.restaurant_name as restaurants
from Orders o
right join Restaurants r
on o.restaurant_id = r.restaurant_id;


















































