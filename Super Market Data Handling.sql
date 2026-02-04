create database 1a;
use 1a;
create table data(  id INT AUTO_INCREMENT PRIMARY KEY,`Invoice ID` varchar(20), Branch enum('Giza','Alex','Cairo'),City varchar(30), `Customer type` enum('Member','Normal'), Gender enum('Male','Female'),`Product line`  enum ('Health and beauty','Electronic accessories','Home and lifestyle','Sports and travel','Fashion accessories','Food and beverages'), `Unit price` decimal(10,2), Quantity int, `Tax 5%` decimal(10,2), Sales decimal(10,2), Date datetime,Time varchar(20), Payment varchar(20), cogs double, `gross margin percentage` double, `gross income` double,Rating decimal(3,1)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


select * from data;
desc data;


-- Top revenue Branch wise
select Branch, max(Sales) as Total_Sales from data group by Branch order by Total_Sales desc limit 1;  
select Branch, max(Sales) as Total_Sales from data group by Branch order by Total_Sales desc;


-- Top revenue City wise
select City, max(Sales) as Total_Sales from data group by City order by Total_Sales desc limit 1;  
select City, max(Sales) as Total_Sales from data group by City order by Total_Sales desc;


-- Top Revenue `Product line` wise and Margin
select `Product line`,max(Sales) as Total_Sales, max(`gross margin percentage`) as Margin from data group by `Product line` order by Total_Sales desc limit 1;
select `Product line`,max(Sales) as Total_Sales, max(`gross margin percentage`) as Margin from data group by `Product line` order by Total_Sales desc;


-- Top Revenue `Customer type` wise
select `Customer type`, max(Sales) as Total_Sales from data group by `Customer type` order by Total_Sales desc limit 1;
select `Customer type`, max(Sales) as Total_Sales from data group by `Customer type` order by Total_Sales desc;


-- Top Payment method
select Gender, Payment, count(Payment) as PQuantity from data group by Gender, Payment order by PQuantity desc limit 1; 
select Gender, Payment, count(Payment) as PQuantity from data group by Gender, Payment order by PQuantity desc;


select Date, Sales from data group by Date, Sales order by Sales desc;


-- Top 10 HIGHEST VALUE INVOICES
select `Invoice ID`, sum(Sales) Sale from data group by `Invoice ID` order by Sale desc limit 10;


select Date, `Unit Price` from data group by date,`Unit price`order by `Unit price` desc limit 10;
select Date, `Unit Price` from data;