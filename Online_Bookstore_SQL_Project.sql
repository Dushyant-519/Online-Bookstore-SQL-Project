create database onlinebook_store;

create table books(
Book_ID	serial primary key,
Title	varchar(100),
Author	varchar(100),
Genre	varchar(100),
Published_Year	int,
Price	numeric(10,2),
Stock	int
);

create table customers(
Customer_ID	serial primary key,
Name	varchar(100),
Email	varchar(100),
Phone	varchar(100),
City	varchar(100),
Country	varchar(100)
);

create table orders(
Order_ID	serial primary key,
Customer_ID	int references customers(customer_id),
Book_ID	int references books(book_id),
Order_Date	DATE,
Quantity	int,
Total_Amount	numeric(10,2)
);

select*from books;
select*from customers;
select*from orders;
--Retrieve all books in the 'Fiction' genre:
select *from books
where genre='Fiction';

--Find books published after the year 1950:
select *from books
where published_year>1950;

--List all customer from the Canada:
select *from customers
where country='Canada';

--Show order placed in november 2023:
select*from orders
where order_date between '2023-11-01' and '2023-11-30';

--Retrieve the total stock of books available:
select sum(stock) as total_stock from books;

--Find the details of the most expensive book:
select * from books
order by price desc limit 1;

--Show all Customers who ordered more than 1 quantity of a book:
select *from orders 
where quantity>1;

--Retrieve all orders where the total amount exceeds $20:
select *from orders 
where total_amount>20;

--List all genre available in the books table:
SELECT DISTINCT genre 
FROM books;

--Find the book with the lowest stock:
select *from books order by stock asc limit 1;

--Calculate the total revenue generated from all order:
select sum(total_amount) from orders;

--Retrieve the total number of books sold for each genre:
select b.genre, sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_id
group by b.genre;

--Find the average price of books in the 'Fantasy' genre:
select avg(price) as average_price
from books
where genre ='Fantasy';

--List customer who have placed at least 2 orders:
select o.customer_id, c.name, count(o.order_id) as order_count
from orders o
join customers c on o.customer_id=c.customer_id
group by o.customer_id, c.name 
having count (order_id)>=2;

--Find the most frequently orderd book:
select o.book_id, b.title,count(o.order_id) as order_count
from orders o
join books b on o.book_id=b.book_id
group by o.book_id, b.title
order by order_count desc limit 1;

--Show the top 3 most expensive books of 'Fantasy'genre
select *from books
where genre ='Fantasy'
order by price desc limit 3;

--Retrieve the total quantity of books sold by each author:
select b.author,sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_id
group by b.author;

--List the cities where customers who spent over $30 are located :
select distinct c.city
from orders o
join customers c on o.customer_id=c.customer_id
where o.total_amount>30;

--Find the customer who spent the most on orders:
select c.customer_id, c.name,sum(o.total_amount) as total_spent
from orders o
join customers c on o.customer_id=c.customer_id
group by c.customer_id, c.name 
order by total_spent desc limit 1;

--Calculate the stock remaining after fulfilling all order:
select b.book_id, b.title,b.stock,coalesce(sum(o.quantity),0) as order_quantity,
b.stock- coalesce (sum(o.quantity),0) as remaining_quantity
from books b
left join orders o on b.book_id=o.book_id
group by b.book_id order by b.book_id;


